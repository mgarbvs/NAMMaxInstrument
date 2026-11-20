// Render nam_push_view.js pages to PNG in standalone Max (no Live, no Push).
// Copy nam_push_view.js next to this file, set OUTDIR, open preview.maxpat under a NEW
// file name each time (Max won't re-run an already-open patch).
include("nam_push_view.js");
var OUTDIR = "/tmp/nam-push-preview/";
var V = {};
val = function (n) { return V[n] || 0; };
function run() {
    accent = [0.36, 0.78, 1, 1];
    model = "Deluxe Reverb Vibrato Channel Bright [A2] [+CAB]"; ir = "Mesa_OS_4x12_57_m160"; namCat = "1965 Fender Deluxe Reverb"; irCat = "Mesa Oversized 4x12";
    lvlIn = 0.05; lvlOut = 0.4;
    V = { ir_on_menu: 1, gate_on_menu: 1, gate_thresh_dial: -45, in_gain: 6, tone_on_menu: 1, bass_dial: 7, mid_dial: 3.5, treble_dial: 6.5, bypass_menu: 0 };
    shot(0, [0,0,0,0,0,0,1,0], "nam");
    nav(3, "Deluxe Reverb Normal Channel", "Deluxe Reverb Vibrato Channel Dark", 2, "1965 Fender Bassman", "1968 Marshall Plexi");
    shot(0, [0,1,0,0,0,0,0,0], "nam_browse_model");
    shot(0, [1,0,0,0,0,0,0,0], "nam_browse_cat");
    shot(1, [0,0,0,1,0,0,0,0], "tone");
    V.ir_on_menu = 0; V.gate_on_menu = 0; V.bypass_menu = 1; V.tone_on_menu = 0; lvlIn = 0.001;
    shot(0, [1,0,0,0,0,0,0,0], "nam_off");
    shot(1, [0,0,0,0,0,0,0,1], "tone_off");
    post("PREVIEW DONE\n");
}
function shot(b, t, name) {
    bank = b; touched = t; meterIn = -120; meterOut = -120;
    draw();
    outMatrix.exportimage(OUTDIR + name + ".png", "png");
}
