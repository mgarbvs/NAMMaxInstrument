// nam_push_view.js — Push 3 display for NAM: encoder styling + custom screen.
//
// Wiring (see build_nam_maxpat.py): live.thisdevice -> bang (Live API is not ready
// at loadbang); outlet 0 -> live.push; 1 -> push id for live.observer + live.object
// right inlets; 2 -> observer left inlet; 3 -> live.object. The observer's
// "dictionary <name>" output arrives as "view_state dictionary <name>".
// Mirrors Ableton's Looplet device: observer + request_view_state_change via
// live.object, drawing only y 23..141 so Push's own header/labels stay visible.
//
// Every custom graphic sits under the encoder(s) that drive it (120 px columns).
// The Push adds this picture's light over its own background: black is invisible
// and nothing can darken it, so draw light on black, no filled panels
// (github.com/Cardamien/push3-max-lab, screens/README.md; confirmed with its usbtap).

inlets = 1;
outlets = 4;

var W = 960, H = 160, TOP = 23, BOT = 141, COL = 120;
// Fixed colours are written B,G,R: the Push showed our red (255,69,51) as (48,68,248)
// (usbtap capture, Push 13 beta), while TrackColor-derived colours came out right.
var ACCENT = [0, 0.68, 1, 1];   // orange; fallback when TrackColor is unavailable
var WHITE = [1, 1, 1, 1], GREY = [0.55, 0.55, 0.55, 1], DARK = [0.11, 0.11, 0.11, 1];
var HOT = [0.2, 0.27, 1, 1];   // red
var FONT = "Ableton Sans Medium", BOLD = "Ableton Sans Bold";

// Per-bank encoder styles. "D" keeps Push's dial; "C" = our custom graphic owns
// the column (no dial, small value text, like Looplet's custom bank).
var BANK_LAYOUT = [
    // NAM: Cat, Model, Dry/Wet, IR Cat, IR File, IR Dry/Wet, Gate Thresh, Gate On
    "CCDCCDCC",
    // Tone: Input, NAM Out, Bass, Mid, Treble, Tone On, IR On, Bypass
    "CCCCCCCC"
];

function stylesFor(bank) {
    var l = BANK_LAYOUT[bank];
    if (!l) return null;
    var vis = [], val = [];
    for (var i = 0; i < 8; i++) {
        vis.push(l[i] === "D" ? "Default" : "None");
        val.push(l[i] === "D" ? "Normal" : "Small");
    }
    return { EncodersVisualStyle: vis, EncodersValueStyle: val };
}

// Observing view_state fires on every request (even no-ops), so only send when
// this device is viewed and we haven't yet sent this bank's styles.
function needsSend(active, bank, sentBank) {
    return active && stylesFor(bank) !== null && bank !== sentBank;
}

// "Name [A2] [+CAB]" -> ["Name", ["A2", "+CAB"]]
function splitTags(name) {
    var m = /^(.*?)((?:\s*\[[^\]]*\])+)$/.exec(name);
    if (!m) return [name, []];
    return [m[1], m[2].match(/\[[^\]]*\]/g).map(function (t) { return t.slice(1, -1); })];
}

// Greedy word wrap into at most maxLines; the last line is ellipsized.
// measure(s) -> width in px.
function wrap(s, measure, maxW, maxLines) {
    var words = String(s).replace(/_/g, " ").split(/\s+/), lines = [], cur = "";
    for (var i = 0; i < words.length; i++) {
        var t = cur ? cur + " " + words[i] : words[i];
        if (measure(t) <= maxW || !cur) { cur = t; continue; }
        lines.push(cur); cur = words[i];
        if (lines.length === maxLines) { cur = lines.pop() + " " + words.slice(i).join(" "); break; }
    }
    lines.push(cur);
    var last = lines[lines.length - 1];
    if (measure(last) > maxW) {
        while (last.length > 1 && measure(last + "\u2026") > maxW) last = last.slice(0, -1);
        lines[lines.length - 1] = last + "\u2026";
    }
    return lines;
}

// Tone-stack magnitude in dB at f Hz. Same biquads as eq_curve.jsui / ToneStack.cpp
// (Audio EQ Cookbook; 48 kHz assumed), bass/mid/treble knobs 0..10, 5 = flat.
function eqDb(f, bass, mid, treble) {
    function mag(type, f0, Q, gdb) {
        var a = Math.pow(10, gdb / 40), w0 = 2 * Math.PI * f0 / 48000;
        var al = Math.sin(w0) / (2 * Q), cw = Math.cos(w0), c;
        if (type === "peak") {
            c = [1 + al * a, -2 * cw, 1 - al * a, 1 + al / a, -2 * cw, 1 - al / a];
        } else {
            // high shelf = low shelf with cos(w0) and the b1/a1 signs flipped
            var s = type === "low" ? 1 : -1, k = s * cw;
            var ap = a + 1, am = a - 1, r = 2 * Math.sqrt(a) * al;
            c = [a * (ap - am * k + r), s * 2 * a * (am - ap * k), a * (ap - am * k - r),
                 ap + am * k + r, s * -2 * (am + ap * k), ap + am * k - r];
        }
        var w = 2 * Math.PI * f / 48000;
        var nr = c[0] + c[1] * Math.cos(w) + c[2] * Math.cos(2 * w), ni = -(c[1] * Math.sin(w) + c[2] * Math.sin(2 * w));
        var dr = c[3] + c[4] * Math.cos(w) + c[5] * Math.cos(2 * w), di = -(c[4] * Math.sin(w) + c[5] * Math.sin(2 * w));
        return 10 * Math.log((nr * nr + ni * ni) / (dr * dr + di * di)) / Math.LN10;
    }
    var mdb = 3 * (mid - 5);
    return mag("low", 150, 0.707, 4 * (bass - 5)) + mag("peak", 425, mdb < 0 ? 1.5 : 0.7, mdb) +
           mag("high", 1800, 0.707, 2 * (treble - 5));
}

// Peak-per-column envelope of an IR in dB below its loudest sample (0 = peak,
// floored at -floor), zoomed to the audible part (up to the last sample above the
// floor). Returns {env, frac}: frac = shown part / whole IR, for the length label.
function irEnvelope(samples, n, floor) {
    var max = 0, end = 0, i;
    for (i = 0; i < samples.length; i++) max = Math.max(max, Math.abs(samples[i]));
    var thr = max * Math.pow(10, -floor / 20);
    for (i = 0; i < samples.length; i++) if (Math.abs(samples[i]) > thr) end = i + 1;
    end = Math.min(samples.length, Math.max(end, n));   // at least one sample per column
    var env = [];
    for (var c = 0; c < n; c++) {
        var a = Math.floor(c * end / n), b = Math.max(a + 1, Math.floor((c + 1) * end / n)), p = 0;
        for (i = a; i < b && i < end; i++) p = Math.max(p, Math.abs(samples[i]));
        env.push(max > 0 && p > 0 ? Math.max(-floor, 20 * Math.log(p / max) / Math.LN10) : -floor);
    }
    return { env: env, frac: samples.length ? end / samples.length : 0 };
}

// 3.2 -> "3.2 ms", 1830 -> "1.8 s"
function fmtMs(ms) {
    return ms >= 1000 ? (ms / 1000).toFixed(1) + " s" : ms >= 10 ? Math.round(ms) + " ms" : ms.toFixed(1) + " ms";
}

function toDb(a) { return a > 0.000001 ? 20 * Math.log(a) / Math.LN10 : -120; }
function clamp01(x) { return Math.max(0, Math.min(1, x)); }

// ─── state ───────────────────────────────────────────────────────────────────
var app = null, push = null, thisId = 0;
var active = false, bank = -1, sentBank = -1, touched = [0, 0, 0, 0, 0, 0, 0, 0];
var model = "-", ir = "-", namCat = "", irCat = "", irEnv = null, irLen = "";
var lvlIn = 0, lvlOut = 0, meterIn = -120, meterOut = -120, phase = 0;
var accent = ACCENT, tick = null, outMatrix = null;
var P = this.patcher;

// live.thisdevice bang: the Live API is usable from here on.
function bang() {
    if (app) return;
    thisId = parseInt(new LiveAPI("this_device").id, 10);
    app = new LiveAPI(onSurfaces, "live_app");
    app.property = "control_surfaces";
}

// Callback args: ["control_surfaces", "id", 1, "id", 2, ...]; pick the Push.
function onSurfaces(args) {
    var id = 0;
    for (var i = 1; i + 1 < args.length; i += 2) {
        if (args[i + 1] && /^Push/.test(new LiveAPI("id " + args[i + 1]).type)) id = args[i + 1];
    }
    setPush(id);
}

function setPush(id) {
    dbg("push surface id " + id);
    push = null;
    setActive(false);
    outlet(1, "id", id);
    outlet(2, "property", "view_state");
    if (id) {
        push = new LiveAPI(onViewDevice, "id " + id);
        push.property = "view_device";
    }
}

// Callback args: ["view_device", "id", N]
function onViewDevice(args) {
    setActive(parseInt(args[2], 10) === thisId);
}

function setActive(on) {
    if (on === active) return;
    active = on;
    dbg("viewed " + on);
    sentBank = -1;
    if (!on) { if (tick) tick.cancel(); return; }
    if (!tick) { tick = new Task(draw); tick.interval = 33; }  // ~30 fps while viewed
    tick.repeat();
    sync();
}

// "view_state dictionary <name>" from live.observer; anything else (<empty>) ignored.
function view_state(kind, name) {
    if (kind !== "dictionary") return;
    var d = new Dict(name);
    bank = d.get("BankIndex");
    var t = d.get("EncodersTouched");
    if (t && t.length === 8) touched = t;
    var r = d.get("TrackColor::red");
    accent = typeof r === "number" ? [r / 255, d.get("TrackColor::green") / 255, d.get("TrackColor::blue") / 255, 1] : ACCENT;
    sync();
}

function sync() {
    if (!needsSend(active, bank, sentBank)) return;
    sentBank = bank;
    dbg("bank " + bank + ": sending encoder styles");
    var d = new Dict("nam_push_req");
    d.parse(JSON.stringify(stylesFor(bank)));   // one dict, all keys (only the latest request applies)
    outlet(3, "call", "request_view_state_change", "dictionary", d.name);
}

// ─── data from the patch ─────────────────────────────────────────────────────
function info(m, i, nc, ic) { model = m; ir = i; namCat = nc || ""; irCat = ic || ""; }
// Browse list neighbours; the list shows while NamCat/Model is touched or just changed.
var browse = { m: -1, pm: "-", nm: "-", c: -1, pc: "-", nc: "-" }, browseKind = "m", browseUntil = 0;
function nav(mi, pm, nm, ci, pc, nc) {
    var kind = ci !== browse.c ? "c" : mi !== browse.m ? "m" : null;
    if (kind && browse.m >= 0) { browseKind = kind; browseUntil = Date.now() + 1200; }
    browse = { m: mi, pm: String(pm), nm: String(nm), c: ci, pc: String(pc), nc: String(nc) };
}
function lvl_in(a) { lvlIn = a; }
// "irbuf <buffer name>" each time an IR finishes loading.
function irbuf(name) {
    var b = new Buffer(name), len = b.framecount();
    if (len <= 0) { irEnv = null; return; }
    var r = irEnvelope(b.peek(1, 0, len), 200, 48);
    irEnv = r.env; irLen = fmtMs(b.length() * r.frac);   // Buffer.length() is in ms
}
function lvl_out(a) { lvlOut = a; }

// Opt-in trace (touch ~/Documents/NAM/debug.on, reload): nam_state.js writes debug.log.
function dbg(s) { var b = P && P.getnamed("nodestate"); if (b) b.message("dbg", "push: " + s); }

// Current value of a parameter object in this patcher, by varname.
function val(name) {
    var b = P.getnamed(name);
    return b ? Number(b.getvalueof()) : 0;
}

// ─── drawing helpers ─────────────────────────────────────────────────────────
function dim(c, k) { return [c[0], c[1], c[2], c[3] * k]; }
function fill(g, c, x, y, w, h, r) {
    g.set_source_rgba(c);
    if (r) g.rectangle_rounded(x, y, w, h, r, r); else g.rectangle(x, y, w, h);
    g.fill();
}
function stroke(g, c, x, y, w, h, r, lw) {
    g.set_source_rgba(c); g.set_line_width(lw || 1);
    g.rectangle_rounded(x, y, w, h, r, r); g.stroke();
}
function text(g, s, x, y, size, c, font, align) {   // align: 0 left, 0.5 centre
    g.select_font_face(font || FONT); g.set_font_size(size); g.set_source_rgba(c);
    g.move_to(x - (align ? g.text_measure(s)[0] * align : 0), y); g.show_text(s);
}
function lines(g, s, x, y, size, lh, c, maxW, maxLines, font) {
    g.select_font_face(font || FONT); g.set_font_size(size);
    var ls = wrap(s, function (t) { return g.text_measure(t)[0]; }, maxW, maxLines);
    for (var i = 0; i < ls.length; i++) text(g, ls[i], x, y + i * lh, size, c, font);
    return ls.length;
}
function pill(g, s, x, y, c, solid) {   // returns width
    g.select_font_face(BOLD); g.set_font_size(10);
    var w = g.text_measure(s)[0] + 12;
    fill(g, [0, 0, 0, 1], x - 2, y - 2, w + 4, 19, 9);
    if (solid) fill(g, c, x, y, w, 15, 7); else stroke(g, c, x + 0.5, y + 0.5, w - 1, 14, 7, 1);
    text(g, s, x + 6, y + 11, 10, solid ? [0, 0, 0, 1] : c, BOLD);
    return w;
}
// Push draws each parameter's name (y 25-34) and value (y 40-55) over this
// picture, so custom graphics live in y 58..140.
var Y0 = 58;

// Hex perforation in the accent colour, invisible on the left and fading in to the
// right so text on the left stays clean.
function grill(g, x0, y0, w, h) {
    for (var r = 0, y = y0 + 3; y < y0 + h - 1; r++, y += 6) {
        for (var x = x0 + 3 + (r % 2 ? 3 : 0); x < x0 + w - 1; x += 6) {
            var t = clamp01((x - x0 - 75) / 140);
            if (t > 0) fill(g, dim(accent, 0.45 * t), x - 1.5, y - 1.5, 3, 3, 1.5);
        }
    }
}

// Card spanning encoder columns c0..c1: an accent bar, outlined while touched.
function card(g, c0, c1, k) {
    var x = c0 * COL + 5, w = (c1 - c0 + 1) * COL - 10, hot = false;
    for (var i = c0; i <= c1; i++) hot = hot || touched[i];
    fill(g, dim(accent, k), x, Y0, 3, BOT - Y0 - 2, 1.5);
    if (hot) stroke(g, accent, x + 0.5, Y0 + 0.5, w - 1, BOT - Y0 - 3, 6, 1.5);
    return x + 12;
}

// ─── pages ───────────────────────────────────────────────────────────────────
function drawNam(g) {
    // Amp (Cat + Model): accent perforated grill fading in from the right; while
    // NamCat/Model is touched or just turned, a prev / current / next browse list.
    var x = card(g, 0, 1, 1);
    var kind = touched[0] ? "c" : touched[1] ? "m" : Date.now() < browseUntil ? browseKind : null;
    if (kind) {
        var cur = kind === "c" ? (namCat || "-") : splitTags(model)[0];
        var prev = kind === "c" ? browse.pc : splitTags(browse.pm)[0], next = kind === "c" ? browse.nc : splitTags(browse.nm)[0];
        g.select_font_face(FONT); g.set_font_size(12);
        var m12 = function (t) { return g.text_measure(t)[0]; };
        text(g, wrap(prev, m12, 214, 1)[0], x, 74, 12, GREY);
        fill(g, accent, x - 7, 84, 3, 20, 1.5);
        g.select_font_face(BOLD); g.set_font_size(16);
        text(g, wrap(cur, function (t) { return g.text_measure(t)[0]; }, 214, 1)[0], x, 100, 16, WHITE, BOLD);
        text(g, wrap(next, m12, 214, 1)[0], x, 124, 12, GREY);
    } else {
        grill(g, x - 10, Y0 + 3, 230, BOT - Y0 - 6);
        var name = splitTags(model);
        g.select_font_face(BOLD); g.set_font_size(17);
        var ls = wrap(name[0], function (t) { return g.text_measure(t)[0]; }, 214, 2);
        for (var i = 0; i < ls.length; i++) {
            fill(g, [0, 0, 0, 1], x - 4, 78 + i * 19 - 15, g.text_measure(ls[i])[0] + 8, 20, 3);
            text(g, ls[i], x, 78 + i * 19, 17, WHITE, BOLD);
        }
        for (var px = x, i = 0; i < name[1].length; i++) px += pill(g, name[1][i], px, 120, accent, i === 0) + 4;
    }

    // Cab (IR Cat + IR File): IR name over its waveform (dB envelope, mirrored)
    var irOn = val("ir_on_menu") > 0, k = irOn ? 1 : 0.35;
    x = card(g, 3, 4, k);
    var ww = 590 - x, wy = 112, wh = 22;
    g.select_font_face(BOLD); g.set_font_size(14);
    text(g, wrap(ir, function (t) { return g.text_measure(t)[0]; }, ww - 56, 1)[0], x, 76, 14, dim(WHITE, k), BOLD);
    if (!irOn) pill(g, "IR OFF", 590 - 46, 64, GREY, false);
    else if (irEnv) text(g, irLen, 590, 76, 10, GREY, FONT, 1);
    fill(g, dim([1, 1, 1, 0.2], k), x, wy, ww, 1, 0);
    if (irEnv) {
        var cw = ww / irEnv.length;
        for (i = 0; i < irEnv.length; i++) {
            var h = wh * (1 + irEnv[i] / 48);
            if (h > 0.5) fill(g, dim(irOn ? accent : GREY, k), x + i * cw, wy - h, Math.max(1, cw - 0.4), 2 * h, 0);
        }
    }

    // Gate (Threshold + On): input level vs threshold, so you see where it bites
    var gateOn = val("gate_on_menu") > 0, thr = val("gate_thresh_dial");
    var lvl = meterIn + val("in_gain"), open = lvl > thr;
    x = card(g, 6, 7, gateOn ? 1 : 0.35);
    var mx = x, mw = 945 - 10 - x, my = 92, pos = function (db) { return mx + mw * clamp01((db + 70) / 70); };
    var st = !gateOn ? "OFF" : open ? "OPEN" : "CLOSED";
    g.select_font_face(BOLD); g.set_font_size(10);
    pill(g, st, mx + mw - g.text_measure(st)[0] - 12, 64, !gateOn ? GREY : open ? accent : HOT, gateOn);
    fill(g, [0.2, 0.2, 0.2, 1], mx, my, mw, 12, 3);
    var tx = pos(thr), lx = pos(lvl);
    if (lx > mx) {
        fill(g, dim(HOT, gateOn ? 0.6 : 0.25), mx, my, Math.min(lx, tx) - mx, 12, 0);
        if (lx > tx) fill(g, dim(accent, gateOn ? 1 : 0.35), tx, my, lx - tx, 12, 0);
    }
    var tw = touched[6] ? 3 : 2;
    fill(g, gateOn ? WHITE : GREY, tx - tw / 2, my - 5, tw, 22, 0);
    g.set_source_rgba(gateOn ? WHITE : GREY);
    g.move_to(tx - 5, my - 9); g.line_to(tx + 5, my - 9); g.line_to(tx, my - 3); g.close_path(); g.fill();
    var ticks = [-60, -40, -20, 0];
    for (i = 0; i < ticks.length; i++) text(g, String(ticks[i]), pos(ticks[i]), my + 28, 9, GREY, FONT, 0.5);
}

function drawTone(g) {
    // In / Out meters, one per encoder column
    var m = [meterIn, meterOut];
    for (var c = 0; c < 2; c++) {
        var cx = c * COL + 60, y0 = Y0 + 2, h = BOT - 4 - y0, f = clamp01((m[c] + 60) / 60);
        fill(g, [0.2, 0.2, 0.2, 1], cx - 7, y0, 14, h, 3);
        fill(g, m[c] > -1 ? HOT : touched[c] ? WHITE : accent, cx - 7, y0 + h * (1 - f), 14, h * f, 0);
        for (var t = -48; t <= 0; t += 12) fill(g, [0, 0, 0, 1], cx - 7, y0 + h * (-t / 60), 14, 1, 0);
    }

    // EQ curve across Bass / Mid / Treble
    var toneOn = val("tone_on_menu") > 0, b = val("bass_dial"), md = val("mid_dial"), tr = val("treble_dial");
    var x0 = 250, x1 = 590, yc = 99, sy = 36 / 15;   // +-15 dB visible
    var fx = function (f) { return x0 + (x1 - x0) * Math.log(f / 20) / Math.log(1000); };
    var fy = function (db) { return yc - Math.max(-15, Math.min(15, db)) * sy; };
    var grid = [100, 1000, 10000];
    for (var i = 0; i < 3; i++) fill(g, [1, 1, 1, 0.12], fx(grid[i]), Y0 + 2, 1, BOT - Y0 - 6, 0);
    fill(g, [1, 1, 1, 0.25], x0, yc, x1 - x0, 1, 0);
    var col = toneOn ? accent : GREY;
    g.move_to(x0, yc);
    for (i = 0; i <= 120; i++) {
        var f = 20 * Math.pow(1000, i / 120);
        g.line_to(fx(f), fy(toneOn ? eqDb(f, b, md, tr) : 0));
    }
    g.line_to(x1, yc); g.close_path();
    g.set_source_rgba(dim(col, 0.25)); g.fill();
    g.set_line_width(2); g.set_source_rgba(col);
    for (i = 0; i <= 120; i++) {
        f = 20 * Math.pow(1000, i / 120);
        var y = fy(toneOn ? eqDb(f, b, md, tr) : 0);
        if (i) g.line_to(fx(f), y); else g.move_to(fx(f), y);
    }
    g.stroke();
    var bands = [150, 425, 1800];
    for (i = 0; i < 3; i++) {
        var px = fx(bands[i]), py = fy(toneOn ? eqDb(bands[i], b, md, tr) : 0), r = touched[2 + i] ? 6 : 3.5;
        if (touched[2 + i]) {   // leader down to the encoder that moves this band
            fill(g, dim(WHITE, 0.5), px, py, 1, BOT - 3 - py, 0);
            fill(g, dim(WHITE, 0.5), Math.min(px, 300 + i * COL), BOT - 3, Math.abs(300 + i * COL - px) + 1, 1, 0);
        }
        g.set_source_rgba(touched[2 + i] ? WHITE : col); g.ellipse(px - r, py - r, 2 * r, 2 * r); g.fill();
    }
    if (!toneOn) pill(g, "TONE OFF", x0, 120, GREY, false);

    // Signal chain: TONE -> CAB -> OUT, one node per toggle encoder
    var byp = val("bypass_menu") > 0, on = [toneOn, val("ir_on_menu") > 0, !byp];
    var labels = ["TONE", "CAB", byp ? "BYPASS" : "LIVE"];
    fill(g, dim(WHITE, byp ? 0.15 : 0.3), 606, yc - 1, 348, 2, 0);
    if (!byp) {   // signal dots flowing along the wire, brighter when louder
        phase = (phase + 1.5) % 30;
        var a = 0.25 + 0.75 * clamp01((meterOut + 50) / 50);
        for (var dx = phase; dx < 348; dx += 30) fill(g, dim(accent, a), 606 + dx - 2, yc - 2, 4, 4, 2);
    }
    for (i = 0; i < 3; i++) {
        var nx = 660 + i * COL - 42, k = byp && i < 2 ? 0.35 : 1, lit = on[i] || (i === 2 && byp);
        var c2 = i === 2 && byp ? HOT : on[i] ? accent : GREY;
        fill(g, [0, 0, 0, 1], nx, yc - 16, 84, 32, 16);
        if (lit) fill(g, dim(c2, k), nx, yc - 16, 84, 32, 16);
        else stroke(g, c2, nx + 0.5, yc - 15.5, 83, 31, 16, 1.5);
        if (touched[5 + i]) stroke(g, WHITE, nx - 2.5, yc - 18.5, 89, 37, 18, 1.5);
        text(g, labels[i], nx + 42, yc + 4, 12, lit ? [0, 0, 0, 1] : GREY, BOLD, 0.5);
    }
}

function draw() {
    // Peak meters with a gentle fall (~20 dB/s at 30 fps).
    meterIn = Math.max(toDb(lvlIn), meterIn - 0.7);
    meterOut = Math.max(toDb(lvlOut), meterOut - 0.7);
    var g = new MGraphics(W, H);
    if (!outMatrix) outMatrix = new JitterMatrix(4, "char", W, H);
    // Opaque black under everything (as Looplet does): the Push ignores per-pixel
    // alpha and adds RGB, so translucent strokes must be blended onto black here.
    // Black adds no light; Push's names, values and dials still draw on top.
    fill(g, [0, 0, 0, 1], 0, TOP, W, BOT - TOP, 0);
    if (bank === 0) drawNam(g); else if (bank === 1) drawTone(g);
    new Image(g).tonamedmatrix(outMatrix.name);
    outlet(0, "jit_matrix", outMatrix.name);
}

if (typeof module !== "undefined" && module.exports) {
    module.exports = { stylesFor: stylesFor, needsSend: needsSend, splitTags: splitTags, wrap: wrap, eqDb: eqDb, irEnvelope: irEnvelope, fmtMs: fmtMs };
}
