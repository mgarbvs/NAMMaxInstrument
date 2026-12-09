// nam~.cpp — Max external wrapping nam::DSP from NeuralAmpModelerCore.
//
// M5: Full implementation integrating NeuralAmpModelerCore when available.
//
// Conditional compilation:
//   If NAM/dsp.h is present (NAM_CORE_AVAILABLE=1 set by CMake), the real
//   inference path is compiled. Otherwise, the file compiles to a passthrough
//   fallback so build.sh still works while thirdparty deps are absent.
//
// Sample rate (host rate != model's training rate), decided at load:
//   The model runs at its own rate inside a Lanczos resampler, as the NAM
//   plugin does. Its latency goes out the meta outlet as "latency <samples>".
//   The model is reloaded when the host rate changes (dsp64).
//
// Levels: input is calibrated by (12 dBu - model input_level_dbu) only when
// "calibrate 1" is set (off by default, as the NAM plugin); output is
// normalized to -18 dB loudness when "normalize" is on.
//
// Thread-safety design (mirrors the NAM plugin's staged-swap pattern):
//   - mStagedModel holds a freshly-loaded model from the worker thread.
//   - At the TOP of perform64, if mStagedModel is non-null we atomically swap
//     it into mModel, delete the previous live model, and set a flag that
//     triggers a deferred notification (clock_delay) on the main thread.
//   - No locks in the audio path — only atomic load/exchange.
//   - NEVER allocate in the audio callback. Scratch buffer allocated in dsp64
//     based on maxvectorsize.
//
// Channels: input is one (mono) signal inlet. Models may have 1 or 2 output
// channels, as the NAM plugin: a mono model feeds both outputs the same signal,
// a stereo model feeds L and R from its two outputs.
//
// Outlet order (set up innermost-first, which is outermost in the box UI):
//   0 — (signal) audio out L
//   1 — (signal) audio out R
//   2 — "latency <samples>" after each load (0 unless resampling)
//   3 — bang on load-complete
//   4 — error symbol

extern "C" {
#include "ext.h"
#include "ext_obex.h"
#include "z_dsp.h"
}

#include <atomic>
#include <cmath>
#include <cstring>

// ── NAM core conditional include ─────────────────────────────────────────────
// The CMakeLists.txt sets NAM_CORE_AVAILABLE=1 and adds the include path when
// external_src/thirdparty/NeuralAmpModelerCore/NAM/dsp.h is present.
// The __has_include guard lets this file compile to a passthrough if the
// submodule hasn't been fetched yet.

#ifndef NAM_CORE_AVAILABLE
#  if __has_include(<NAM/dsp.h>)
#    define NAM_CORE_AVAILABLE 1
#  else
#    define NAM_CORE_AVAILABLE 0
#  endif
#endif

#if NAM_CORE_AVAILABLE
#  include <NAM/dsp.h>
#  include <NAM/get_dsp.h>
#  include <NAM/slimmable.h>
#  include <NAM/activations.h>
// AudioDSPTools' resampler is lifted from iPlug2 and expects iplug::PI and
// DEFAULT_BLOCK_SIZE; the Max SDK defines PI as a macro, so park that first.
#  pragma push_macro("PI")
#  undef PI
namespace iplug { static const double PI = 3.14159265358979323846; }
#  ifndef DEFAULT_BLOCK_SIZE
#    define DEFAULT_BLOCK_SIZE 1024
#  endif
#  include <dsp/ResamplingContainer/ResamplingContainer.h>
#  pragma pop_macro("PI")
#  include <filesystem>
#  include <fstream>
#  include <functional>
#  include <memory>
#  include <thread>
#  include <string>
#  include <vector>

// Largest block the model/resampler is prepared for (Max's own ceiling).
static constexpr int kMaxBlock = 4096;
// Input level the device is assumed to be fed at, as the NAM plugin.
static constexpr double kInputDBu = 12.0;

typedef dsp::ResamplingContainer<NAM_SAMPLE, 1, 12> t_resampler;          // 1 in -> 1 out
typedef dsp::ResamplingContainer<NAM_SAMPLE, 1, 12, 2> t_resampler_stereo; // 1 in -> 2 out

// The container's GetLatency() is its warm-up length, not its group delay (44.1k: 27 vs 28.9,
// 96k: 42 vs 45.0), so a PDC based on it leaves the wet path late. Measure the delay of an
// identical container with a 200 Hz sine (period >> delay) and round it.
static long measure_resampler_latency(double modelRate, double hostRate)
{
    t_resampler rs(modelRate);
    rs.Reset(hostRate, kMaxBlock);
    const int n = (int)(hostRate / 4) / 64 * 64;
    const double f = 200.0, w = 2.0 * 3.14159265358979323846 * f / hostRate;
    std::vector<NAM_SAMPLE> in(n), out(n);
    for (int i = 0; i < n; ++i) in[i] = std::sin(w * i);
    std::function<void(NAM_SAMPLE **, NAM_SAMPLE **, int)> identity =
        [](NAM_SAMPLE **a, NAM_SAMPLE **b, int k) { std::memcpy(b[0], a[0], k * sizeof(NAM_SAMPLE)); };
    for (int o = 0; o < n; o += 64) {
        NAM_SAMPLE *ip = in.data() + o, *op = out.data() + o;
        rs.ProcessBlock(&ip, &op, 64, identity);
    }
    double s = 0.0, c = 0.0;
    for (int i = n / 2; i < n; ++i) { s += out[i] * std::sin(w * i); c += out[i] * std::cos(w * i); }
    double d = std::atan2(-c, s) / w;           // samples, mod one period
    if (d < 0.0) d += hostRate / f;
    return std::lround(d);
}

// Everything the audio thread needs for one loaded model.
struct LoadedModel {
    std::unique_ptr<nam::DSP>   dsp;
    std::unique_ptr<t_resampler> resampler;   // null unless the model runs at its own rate (mono-out models)
    std::unique_ptr<t_resampler_stereo> resamplerStereo;  // same, for 2-out models
    int    outChans = 1;     // model output channels (1 or 2)
    std::function<void(NAM_SAMPLE **, NAM_SAMPLE **, int)> process;  // dsp->process, for the resampler
    double inGain   = 1.0;   // input calibration
    double normGain = 1.0;   // output loudness normalization
    long   latency  = 0;     // samples (resampler only)
};
#endif

// ── Object struct ────────────────────────────────────────────────────────────

typedef struct _nam {
    t_pxobject  ob;

    // Outlets (created innermost-first so outermost = index 0)
    void       *error_out;          // outlet 4 — error symbol
    void       *load_complete_out;  // outlet 3 — bang on load-complete
    void       *meta_out;           // outlet 2 — latency <samples>

    // Parameters
    std::atomic<long>   bypass;
    std::atomic<long>   mNormalize;   // 1 = apply output loudness normalization
    std::atomic<long>   mCalibrate;   // 1 = apply input calibration (off by default, as the plugin)
    std::atomic<double> mNormGain;    // linear gain from model loudness (1.0 if unknown)
    std::atomic<double> slim;         // 0 = smallest submodel .. 1 = full size (slimmable models only)

#if NAM_CORE_AVAILABLE
    // Model state — atomic staged-swap pattern
    std::atomic<LoadedModel *> mModel;        // live model (audio thread owns it)
    std::atomic<LoadedModel *> mStagedModel;  // freshly loaded, waiting to swap in
    std::atomic<long>       mLatency;      // latency of the live model, for the clock
    std::atomic<double>     mSampleRate;   // host rate from dsp64 (0 until DSP first starts)
    double                  mLoadedRate;   // host rate the last load was prepared for (main thread)
    char                    mPath[2048];   // last requested model, for reload on rate change

    // Worker thread — one load at a time
    std::thread             mWorkerThread;
    std::atomic<bool>       mWorkerRunning;

    // Clock for deferred main-thread notification after model swap
    void                   *mLoadClock;
    std::atomic<bool>       mPendingLoadNotify;    // true → next clock fires bang
    std::atomic<bool>       mPendingErrorNotify;   // true → next clock fires error
    char                    mErrorMsg[512];         // written by worker, read by clock cb

    // Scratch buffers handed to the model (allocated in dsp64). NAM_SAMPLE is
    // double unless NAM_SAMPLE_FLOAT is defined.
    NAM_SAMPLE *mScratchIn;   // maxvectorsize samples
    NAM_SAMPLE *mScratchOut;  // maxvectorsize samples (L)
    NAM_SAMPLE *mScratchOut2; // maxvectorsize samples (R; stereo models)
    long        mScratchSize; // allocated size (in samples)
#endif
} t_nam;

static t_class *s_nam_class = nullptr;

// ── Forward declarations ─────────────────────────────────────────────────────

static void *nam_new(t_symbol *s, long argc, t_atom *argv);
static void  nam_free(t_nam *x);
static void  nam_assist(t_nam *x, void *b, long m, long a, char *s);
static void  nam_dsp64(t_nam *x, t_object *dsp64, short *count, double samplerate,
                       long maxvectorsize, long flags);
static void  nam_perform64(t_nam *x, t_object *dsp64, double **ins, long numins,
                           double **outs, long numouts, long sampleframes,
                           long flags, void *userparam);
static void  nam_load(t_nam *x, t_symbol *s);
static void  nam_reset(t_nam *x);
static void  nam_bypass(t_nam *x, long v);
static void  nam_normalize(t_nam *x, long v);
static void  nam_calibrate(t_nam *x, long v);
static void  nam_slim(t_nam *x, double v);

#if NAM_CORE_AVAILABLE
static void  nam_clock_tick(t_nam *x);
#endif

// ── ext_main ─────────────────────────────────────────────────────────────────

extern "C" void ext_main(void *)
{
    t_class *c = class_new("nam~",
                           (method)nam_new, (method)nam_free,
                           (long)sizeof(t_nam), 0L, A_GIMME, 0);

    class_addmethod(c, (method)nam_dsp64,   "dsp64",   A_CANT,  0);
    class_addmethod(c, (method)nam_assist,  "assist",  A_CANT,  0);
    class_addmethod(c, (method)nam_load,    "load",    A_SYM,   0);
    class_addmethod(c, (method)nam_reset,   "reset",   0);
    class_addmethod(c, (method)nam_bypass,    "bypass",    A_LONG,  0);
    class_addmethod(c, (method)nam_normalize, "normalize", A_LONG,  0);
    class_addmethod(c, (method)nam_calibrate, "calibrate", A_LONG,  0);
    class_addmethod(c, (method)nam_slim,      "slim",      A_FLOAT, 0);

#if NAM_CORE_AVAILABLE
    // The NAM plugin enables this in its constructor.
    nam::activations::Activation::enable_fast_tanh();
#endif

    class_dspinit(c);
    class_register(CLASS_BOX, c);
    s_nam_class = c;
}

// ── nam_new ──────────────────────────────────────────────────────────────────

static void *nam_new(t_symbol *, long, t_atom *)
{
    t_nam *x = (t_nam *)object_alloc(s_nam_class);
    if (!x) return nullptr;

    dsp_setup((t_pxobject *)x, 1);  // 1 signal inlet

    // Outlets created innermost-first; the rightmost outlet (highest index
    // in the UI) must be created first.
    x->error_out         = outlet_new(x, (char *)"symbol"); // outlet 4
    x->load_complete_out = bangout(x);                       // outlet 3
    x->meta_out          = outlet_new(x, nullptr);           // outlet 2
    outlet_new(x, "signal");                                  // outlet 1 (R)
    outlet_new(x, "signal");                                  // outlet 0 (L)

    x->bypass.store(0);
    x->mNormalize.store(1);     // output normalization on by default (matches plugin)
    x->mCalibrate.store(0);     // input calibration off by default (matches plugin)
    x->mNormGain.store(1.0);
    x->slim.store(1.0);        // full size (the plugin's own default is 0.0 = smallest)

#if NAM_CORE_AVAILABLE
    x->mModel.store(nullptr);
    x->mStagedModel.store(nullptr);
    x->mLatency.store(0);
    x->mSampleRate.store(0.0);
    x->mLoadedRate = 0.0;
    x->mPath[0] = '\0';
    x->mWorkerRunning.store(false);
    x->mPendingLoadNotify.store(false);
    x->mPendingErrorNotify.store(false);
    x->mErrorMsg[0] = '\0';
    x->mScratchIn   = nullptr;
    x->mScratchOut  = nullptr;
    x->mScratchOut2 = nullptr;
    x->mScratchSize = 0;

    // Clock for deferred outlet calls from the main thread
    x->mLoadClock = clock_new(x, (method)nam_clock_tick);
#endif

    return x;
}

// ── nam_free ─────────────────────────────────────────────────────────────────

static void nam_free(t_nam *x)
{
    dsp_free((t_pxobject *)x);

#if NAM_CORE_AVAILABLE
    // Stop any in-progress worker thread before freeing model memory.
    if (x->mWorkerThread.joinable()) {
        x->mWorkerThread.join();
    }

    // Free the clock
    if (x->mLoadClock) {
        clock_unset(x->mLoadClock);
        freeobject((t_object *)x->mLoadClock);
        x->mLoadClock = nullptr;
    }

    // Delete both models (the staged one was never swapped in)
    delete x->mModel.exchange(nullptr);
    delete x->mStagedModel.exchange(nullptr);

    // Free scratch buffers
    delete[] x->mScratchIn;
    delete[] x->mScratchOut;
    delete[] x->mScratchOut2;
    x->mScratchIn   = nullptr;
    x->mScratchOut  = nullptr;
    x->mScratchOut2 = nullptr;
    x->mScratchSize = 0;
#endif
}

// ── nam_assist ───────────────────────────────────────────────────────────────

static void nam_assist(t_nam *, void *, long m, long a, char *s)
{
    if (m == ASSIST_INLET) {
        snprintf(s, 256, "(signal) mono audio in / messages: load <path>, reset, bypass 0|1, normalize 0|1, calibrate 0|1, slim 0..1");
    } else {
        switch (a) {
            case 0: snprintf(s, 256, "(signal) audio out L"); break;
            case 1: snprintf(s, 256, "(signal) audio out R (copy of L for mono models)"); break;
            case 2: snprintf(s, 256, "latency <samples> after each load"); break;
            case 3: snprintf(s, 256, "bang on load-complete"); break;
            case 4: snprintf(s, 256, "error symbol"); break;
        }
    }
}

// ── nam_dsp64 ────────────────────────────────────────────────────────────────

static void nam_dsp64(t_nam *x, t_object *dsp64, short *, double samplerate,
                      long maxvectorsize, long)
{
#if NAM_CORE_AVAILABLE
    // Rate handling is baked in at load, so a new host rate means a reload.
    x->mSampleRate.store(samplerate);
    if (x->mPath[0] && x->mLoadedRate != samplerate)
        nam_load(x, gensym(x->mPath));

    // Allocate scratch buffers sized for the block size.
    // We allocate here (dsp64 callback, main thread before audio starts) — NOT
    // in perform64. This avoids any allocation in the audio callback.
    if (maxvectorsize > x->mScratchSize) {
        delete[] x->mScratchIn;
        delete[] x->mScratchOut;
        delete[] x->mScratchOut2;
        x->mScratchIn   = new NAM_SAMPLE[maxvectorsize];
        x->mScratchOut  = new NAM_SAMPLE[maxvectorsize];
        x->mScratchOut2 = new NAM_SAMPLE[maxvectorsize];
        x->mScratchSize = maxvectorsize;
    }
#endif
    object_method(dsp64, gensym("dsp_add64"), x, (method)nam_perform64, 0, nullptr);
}

// ── nam_perform64 ────────────────────────────────────────────────────────────
//
// Audio thread. No allocation, no locks, no outlet calls here.
// Outlet notification is deferred via clock_delay (main thread).

static void nam_perform64(t_nam *x, t_object *, double **ins, long,
                          double **outs, long, long sampleframes, long, void *)
{
    double *in  = ins[0];
    double *out = outs[0];
    double *outR = outs[1];

#if NAM_CORE_AVAILABLE
    // ── Staged-swap: bring in a freshly loaded model ──────────────────
    // If a new model is waiting, exchange it atomically into mModel and
    // delete the old one. Set a flag; the clock (main thread) will fire
    // the load-complete bang.
    LoadedModel *staged = x->mStagedModel.exchange(nullptr);
    if (staged) {
        x->mNormGain.store(staged->normGain);
        x->mLatency.store(staged->latency);

        LoadedModel *old = x->mModel.exchange(staged);
        delete old;
        x->mPendingLoadNotify.store(true);
        // Schedule the deferred notification on the main/scheduler thread.
        // clock_delay with 0 ms fires as soon as the main thread is idle.
        clock_delay(x->mLoadClock, 0);
    }

    // ── Process ──────────────────────────────────────────────────────
    LoadedModel *model = x->mModel.load();

    if (!x->bypass.load() && model && sampleframes <= kMaxBlock && sampleframes <= x->mScratchSize) {
        // Copy in → scratch (NAM_SAMPLE buffer), applying input calibration.
        NAM_SAMPLE *scratch_in  = x->mScratchIn;
        NAM_SAMPLE *scratch_out = x->mScratchOut;
        NAM_SAMPLE *scratch_out2 = x->mScratchOut2;
        NAM_SAMPLE *outPtrs[2] = { scratch_out, scratch_out2 };
        const double inGain = x->mCalibrate.load() ? model->inGain : 1.0;
        for (long i = 0; i < sampleframes; ++i) {
            scratch_in[i] = static_cast<NAM_SAMPLE>(in[i] * inGain);
        }

        // Mono in, 1 or 2 channels out via NAM_SAMPLE** (array of channel pointers).
        if (model->resamplerStereo)
            model->resamplerStereo->ProcessBlock(&scratch_in, outPtrs, static_cast<int>(sampleframes), model->process);
        else if (model->resampler)
            model->resampler->ProcessBlock(&scratch_in, outPtrs, static_cast<int>(sampleframes), model->process);
        else
            model->dsp->process(&scratch_in, outPtrs, static_cast<int>(sampleframes));

        // Copy scratch_out → out (R = L for mono models), applying the output
        // normalization gain (1.0 when normalization is off or loudness unknown).
        const double g = x->mNormalize.load() ? x->mNormGain.load() : 1.0;
        const NAM_SAMPLE *srcR = model->outChans == 2 ? scratch_out2 : scratch_out;
        for (long i = 0; i < sampleframes; ++i) {
            out[i]  = static_cast<double>(scratch_out[i]) * g;
            outR[i] = static_cast<double>(srcR[i]) * g;
        }
    } else {
        // Bypass or no model: passthrough
        for (long i = 0; i < sampleframes; ++i) out[i] = outR[i] = in[i];
    }

#else
    // Passthrough fallback — NAM core not available
    if (x->bypass.load()) {
        for (long i = 0; i < sampleframes; ++i) out[i] = outR[i] = in[i];
    } else {
        for (long i = 0; i < sampleframes; ++i) out[i] = outR[i] = in[i];
    }
#endif
}

// ── nam_clock_tick ───────────────────────────────────────────────────────────
// Called on the main/scheduler thread (safe to call outlets).

#if NAM_CORE_AVAILABLE
static void nam_clock_tick(t_nam *x)
{
    if (x->mPendingErrorNotify.exchange(false)) {
        outlet_anything(x->error_out, gensym(x->mErrorMsg[0] ? x->mErrorMsg : "load failed"), 0, nullptr);
    }
    if (x->mPendingLoadNotify.exchange(false)) {
        t_atom lat;
        atom_setlong(&lat, x->mLatency.load());
        outlet_anything(x->meta_out, gensym("latency"), 1, &lat);
        outlet_bang(x->load_complete_out);
    }
}
#endif

// ── Dilation scaling (integer oversampling) ──────────────────────────────────
// ── nam_load ─────────────────────────────────────────────────────────────────
//
// Spawns a worker thread to call nam::get_dsp(path). Does NOT block the
// message (main) thread. The worker stores the result in mStagedModel; the
// audio thread swaps it in on the next block.

static void nam_load(t_nam *x, t_symbol *s)
{
    if (!s || !s->s_name || s->s_name[0] == '\0') {
        object_error((t_object *)x, "nam~: load requires a path argument");
        return;
    }

#if NAM_CORE_AVAILABLE
    // If a previous worker is still running, join it before starting a new one.
    // (Rapid successive loads: the last one wins; earlier staged models are
    // overwritten in mStagedModel — the audio thread will only ever see the
    // latest one because exchange() replaces whatever is there.)
    if (x->mWorkerThread.joinable()) {
        x->mWorkerThread.join();
    }

    std::string path(s->s_name);
    if (s->s_name != x->mPath)
        snprintf(x->mPath, sizeof(x->mPath), "%s", s->s_name);

    double hostRate = x->mSampleRate.load();
    if (hostRate <= 0.0) hostRate = sys_getsr();
    x->mLoadedRate = hostRate;

    x->mWorkerRunning.store(true);
    x->mWorkerThread = std::thread([x, path, hostRate]() {
        try {
            nlohmann::json j;
            {
                std::ifstream f{std::filesystem::path(path)};
                if (!f) throw std::runtime_error("cannot open file");
                f >> j;
            }
            // Unknown rate: assume 48k.
            double modelRate = (j.contains("sample_rate") && j["sample_rate"].is_number())
                                 ? j["sample_rate"].get<double>() : 48000.0;
            if (modelRate <= 0.0) modelRate = 48000.0;

            // Host rate differs: run the model at its own rate inside a resampler.
            const bool resample = hostRate > 0.0 && hostRate != modelRate;
            const char *rateMode = resample ? "resampled" : "native";

            // nam::get_dsp constructs the appropriate DSP subclass (WaveNet,
            // LSTM, container, ...) from the .nam JSON.
            auto loaded = std::make_unique<LoadedModel>();
            loaded->dsp = nam::get_dsp(j);
            nam::DSP *dsp = loaded->dsp.get();
            if (dsp->NumInputChannels() != 1 || (dsp->NumOutputChannels() != 1 && dsp->NumOutputChannels() != 2))
                throw std::runtime_error("model must be mono in / mono or stereo out");
            loaded->outChans = dsp->NumOutputChannels();

            int modelMaxBlock = kMaxBlock;
            if (resample) {
                loaded->process = [dsp](NAM_SAMPLE **in, NAM_SAMPLE **out, int n) { dsp->process(in, out, n); };
                if (loaded->outChans == 2) {
                    loaded->resamplerStereo = std::make_unique<t_resampler_stereo>(modelRate);
                    loaded->resamplerStereo->Reset(hostRate, kMaxBlock);
                } else {
                    loaded->resampler = std::make_unique<t_resampler>(modelRate);
                    loaded->resampler->Reset(hostRate, kMaxBlock);
                }
                loaded->latency = measure_resampler_latency(modelRate, hostRate);
                modelMaxBlock = (int)std::ceil(kMaxBlock * modelRate / hostRate);
            }
            dsp->ResetAndPrewarm(modelRate, modelMaxBlock);

            // Apply the current slim setting before the model goes live.
            if (auto *slimmable = dynamic_cast<nam::SlimmableModel *>(dsp))
                slimmable->SetSlimmableSize(x->slim.load());

            // Levels. Output: -18 dB loudness target (gain 1.0 if the model
            // has no loudness). Input: calibrate to the model's stated level.
            const bool   hasL = dsp->HasLoudness();
            const double loud = hasL ? dsp->GetLoudness() : 0.0;
            const double inDB = dsp->HasInputLevel() ? kInputDBu - dsp->GetInputLevel() : 0.0;
            loaded->normGain = hasL ? std::pow(10.0, (-18.0 - loud) / 20.0) : 1.0;
            loaded->inGain   = std::pow(10.0, inDB / 20.0);
            object_post((t_object *)x,
                "nam~: loaded — %d out ch, model %.0f Hz, host %.0f Hz: %s, latency %ld; input cal %+.2f dB, calibrate=%ld; loudness %s%.2f dB, normGain %.3f, normalize=%ld",
                loaded->outChans, modelRate, hostRate, rateMode, loaded->latency, inDB, x->mCalibrate.load(),
                hasL ? "" : "(none) ", loud, loaded->normGain, x->mNormalize.load());

            // Store into the staged slot. The audio thread will pick this up
            // on its next block and swap it into mModel.
            // If a previous staged model was never consumed (very fast reload),
            // delete it now.
            LoadedModel *old_staged = x->mStagedModel.exchange(loaded.release());
            delete old_staged;

        } catch (const std::exception &e) {
            snprintf(x->mErrorMsg, sizeof(x->mErrorMsg),
                     "nam~: load failed for '%s': %s", path.c_str(), e.what());
            object_error((t_object *)x, "%s", x->mErrorMsg);
            x->mPendingErrorNotify.store(true);
            clock_delay(x->mLoadClock, 0);
        } catch (...) {
            snprintf(x->mErrorMsg, sizeof(x->mErrorMsg),
                     "nam~: load failed for '%s': unknown exception", path.c_str());
            object_error((t_object *)x, "%s", x->mErrorMsg);
            x->mPendingErrorNotify.store(true);
            clock_delay(x->mLoadClock, 0);
        }
        x->mWorkerRunning.store(false);
    });
    // Thread is detached from the calling code; nam_free will join it.
    // (We keep the thread joinable in mWorkerThread for cleanup.)

    object_post((t_object *)x, "nam~: loading '%s' on worker thread ...", s->s_name);

#else
    // Passthrough fallback — report what would happen
    object_post((t_object *)x, "nam~: load '%s' (NAM core not available — passthrough mode)",
                s->s_name);
#endif
}

// ── nam_reset ────────────────────────────────────────────────────────────────

static void nam_reset(t_nam *x)
{
#if NAM_CORE_AVAILABLE
    if (x->mModel.load()) {
        // No-op: the model is Reset and prewarmed once, at load.
        object_post((t_object *)x, "nam~: reset is a no-op");
    } else {
        object_post((t_object *)x, "nam~: reset (no model loaded)");
    }
#else
    object_post((t_object *)x, "nam~: reset (NAM core not available)");
#endif
}

// ── nam_bypass ───────────────────────────────────────────────────────────────

static void nam_bypass(t_nam *x, long v)
{
    x->bypass.store(v ? 1 : 0);
}

// ── nam_normalize ────────────────────────────────────────────────────────────

static void nam_normalize(t_nam *x, long v)
{
    x->mNormalize.store(v ? 1 : 0);
    object_post((t_object *)x, "nam~: normalize=%ld (current normGain %.3f)",
                x->mNormalize.load(), x->mNormGain.load());
}

// ── nam_calibrate ────────────────────────────────────────────────────────────

static void nam_calibrate(t_nam *x, long v)
{
    x->mCalibrate.store(v ? 1 : 0);
    object_post((t_object *)x, "nam~: calibrate=%ld", x->mCalibrate.load());
}

// ── nam_slim ─────────────────────────────────────────────────────────────────

static void nam_slim(t_nam *x, double v)
{
    if (v < 0.0) v = 0.0;
    if (v > 1.0) v = 1.0;
    x->slim.store(v);
#if NAM_CORE_AVAILABLE
    // SetSlimmableSize is built to be called off the audio thread (it prewarms
    // the new submodel, then swaps it in atomically). Non-slimmable models
    // ignore the message.
    // ponytail: a load completing at this exact moment could free the model
    // under us (perform64 deletes the old one); hand deletes to the main
    // thread if that ever bites.
    LoadedModel *model = x->mModel.load();
    if (model)
        if (auto *slimmable = dynamic_cast<nam::SlimmableModel *>(model->dsp.get()))
            slimmable->SetSlimmableSize(v);
#endif
}
