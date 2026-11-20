"use strict";
const assert = require("assert");
const { stylesFor, needsSend, splitTags, wrap, eqDb, irEnvelope, fmtMs } = require("../m4l/nam_push_view.js");

let passed = 0, failed = 0;
function test(name, fn) {
    try { fn(); console.log("  PASS", name); passed++; }
    catch (e) { console.error("  FAIL", name, "\n      ", e.message); failed++; }
}

test("styles: 8 entries per key, per bank", () => {
    for (const b of [0, 1]) {
        const s = stylesFor(b);
        assert.strictEqual(s.EncodersVisualStyle.length, 8);
        assert.strictEqual(s.EncodersValueStyle.length, 8);
    }
    assert.strictEqual(stylesFor(2), null);
});
test("NAM bank: native dials only on the two Dry/Wet encoders", () => {
    const v = stylesFor(0).EncodersVisualStyle;
    assert.deepStrictEqual(v.map((x, i) => x === "Default" ? i : -1).filter(i => i >= 0), [2, 5]);
    assert.strictEqual(stylesFor(0).EncodersValueStyle[0], "Small");
});
test("needsSend: once per bank while active, never when inactive (echo guard)", () => {
    assert.strictEqual(needsSend(true, 0, -1), true);
    assert.strictEqual(needsSend(true, 0, 0), false);   // our own request echoing back
    assert.strictEqual(needsSend(true, 1, 0), true);    // bank changed
    assert.strictEqual(needsSend(false, 0, -1), false);
    assert.strictEqual(needsSend(true, 7, -1), false);  // unknown bank
});
test("splitTags", () => {
    assert.deepStrictEqual(splitTags("Fender [A2] [+CAB]"), ["Fender", ["A2", "+CAB"]]);
    assert.deepStrictEqual(splitTags("Plain"), ["Plain", []]);
});
test("wrap: 2 lines max, last one ellipsized", () => {
    const m = s => s.length * 10;
    assert.deepStrictEqual(wrap("Deluxe Reverb", m, 200, 2), ["Deluxe Reverb"]);
    assert.deepStrictEqual(wrap("aaaa bbbb cccc", m, 100, 2), ["aaaa bbbb", "cccc"]);
    const l = wrap("aaaa bbbb cccc dddd eeee", m, 100, 2);
    assert.strictEqual(l.length, 2);
    assert.ok(l[1].endsWith("\u2026") && m(l[1]) <= 100);
    assert.deepStrictEqual(wrap("SLAMMIN_DUMBLE", m, 200, 2), ["SLAMMIN DUMBLE"]);
});
test("eqDb: flat at 5/5/5, bass boost at 10, treble cut at 0", () => {
    assert.ok(Math.abs(eqDb(1000, 5, 5, 5)) < 1e-9);
    assert.ok(eqDb(50, 10, 5, 5) > 15);
    assert.ok(eqDb(10000, 5, 5, 0) < -8);
    assert.ok(eqDb(425, 5, 10, 5) > 5);
    assert.ok(Math.abs(eqDb(20, 5, 5, 10)) < 0.5);       // treble shelf leaves the lows alone
    assert.ok(Math.abs(eqDb(20, 7, 5, 5) - 8) < 0.5);    // bass 7 = +8 dB shelf (4 dB/step)
    assert.ok(Math.abs(eqDb(20000, 5, 5, 10) - 10) < 1); // treble 10 = +10 dB
});

test("irEnvelope: 0 dB at the peak, decays, floored, n columns", () => {
    const s = Array.from({ length: 1000 }, (_, i) => (i % 2 ? -1 : 1) * Math.exp(-i / 100));
    const { env: e } = irEnvelope(s, 10, 48);
    assert.strictEqual(e.length, 10);
    assert.ok(Math.abs(e[0]) < 1e-9);
    assert.ok(e[1] < e[0] && e[9] < e[5]);
    assert.ok(e.every(v => v >= -48));
    assert.deepStrictEqual(irEnvelope([0, 0, 0], 3, 48).env, [-48, -48, -48]);
});
test("irEnvelope zooms to the audible part (short cab IR in a long file)", () => {
    const s = new Array(48000).fill(0);
    for (let i = 0; i < 200; i++) s[i] = Math.exp(-i / 20);   // below -48 dB from sample ~111
    const r = irEnvelope(s, 100, 48);
    assert.ok(r.frac > 0.002 && r.frac < 0.003, String(r.frac));   // ~111 / 48000
    assert.ok(r.env[50] > -48 && r.env[50] < r.env[0]);   // the decay fills the plot
});
test("fmtMs", () => {
    assert.strictEqual(fmtMs(3.24), "3.2 ms");
    assert.strictEqual(fmtMs(85.4), "85 ms");
    assert.strictEqual(fmtMs(1830), "1.8 s");
});

console.log(`\n${passed} passed, ${failed} failed`);
process.exit(failed > 0 ? 1 : 0);
