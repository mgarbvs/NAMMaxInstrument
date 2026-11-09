#!/usr/bin/env python3
"""Checks for scripts/freeze_amxd.py.

  python3 tests/test_freeze_amxd.py [max_frozen.amxd]

Freezes m4l/NAM.maxpat to a temp file and checks the embedded files match the
sources. If a device frozen by Max itself is given, also checks that parsing it
and rewriting it with write_frozen reproduces it byte-for-byte.
"""

import io
import json
import os
import struct
import sys
import tempfile
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "scripts"))
from freeze_amxd import freeze, write_frozen  # noqa: E402


def read_frozen(data):
    assert data[:4] == b"ampf" and struct.unpack("<I", data[20:24])[0] == 7, "not frozen"
    base = 32
    assert data[base:base + 4] == b"mx@c"
    dlst = base + struct.unpack(">I", data[base + 12:base + 16])[0]
    assert data[dlst:dlst + 4] == b"dlst"
    end = dlst + struct.unpack(">I", data[dlst + 4:dlst + 8])[0]
    entries, p = [], dlst + 8
    while p < end:
        dlen = struct.unpack(">I", data[p + 4:p + 8])[0]
        f, q = {}, p + 8
        while q < p + dlen:
            flen = struct.unpack(">I", data[q + 4:q + 8])[0]
            f[data[q:q + 4]] = data[q + 8:q + flen]
            q += flen
        u = lambda k: struct.unpack(">I", f[k])[0]  # noqa: E731
        entries.append((f[b"fnam"].rstrip(b"\0").decode(), f[b"type"], u(b"flag"),
                        u(b"mdat"), data[base + u(b"of32"):base + u(b"of32") + u(b"sz32")]))
        p += dlen
    return entries


def main():
    if len(sys.argv) > 1:
        ref = open(sys.argv[1], "rb").read()
        assert write_frozen(read_frozen(ref)) == ref, "round-trip of Max's frozen device differs"
        print("PASS  Max-frozen device round-trips byte-for-byte")

    m4l = os.path.join(ROOT, "m4l")
    with tempfile.TemporaryDirectory() as tmp:
        out = os.path.join(tmp, "NAM.amxd")
        freeze(os.path.join(m4l, "NAM.maxpat"), out)
        data = open(out, "rb").read()
    entries = {e[0]: e for e in read_frozen(data)}
    assert write_frozen(list(entries.values())) == data
    patch = json.loads(entries["NAM.amxd"][4].rstrip(b"\0"))
    assert entries["NAM.amxd"][2] == 0x11
    for name in ["nam_loader.js", "nam_state.js", "nam_collapse.js", "eq_curve.jsui",
                 "amp_grill.png"]:
        assert entries[name][4] == open(os.path.join(m4l, name), "rb").read(), name
    assert entries["nam_state.js"][2] == 8, "node.script file needs flag 8"
    for ext in ["nam~", "namtone~", "namgate_trigger~", "namgate_gain~", "irconv~",
                "irdisplay~"]:
        exe = open(os.path.join(m4l, ext + ".mxo", "Contents", "MacOS", ext), "rb").read()
        assert entries[ext + ".mxo"][1] == b"iLaX" and entries[ext + "/executable"][4] == exe, ext
        with zipfile.ZipFile(io.BytesIO(entries[ext + "/zipfile"][4])) as z:
            # maxzlib needs Max's layout: deflated, sizes in local headers, no data descriptors
            assert all(i.compress_type == zipfile.ZIP_DEFLATED and not i.flag_bits & 8
                       for i in z.infolist()), ext
            assert z.read(f"{ext}.mxo/Contents/MacOS/{ext}") == exe, ext
    assert "NAM.maxpat" not in entries and patch["patcher"]["project"]["amxdtype"] == 1633771873
    print("PASS  fresh freeze embeds current sources (%d entries)" % len(entries))


if __name__ == "__main__":
    main()
