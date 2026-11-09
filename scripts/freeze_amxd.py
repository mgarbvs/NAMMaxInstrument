#!/usr/bin/env python3
"""freeze_amxd.py — Build a frozen .amxd (dependencies embedded), like Max's
"Freeze Device" button.

Frozen layout (reverse-engineered from a Max 9.1 frozen device):
  "ampf" LE(4)  "aaaameta" LE(4) LE(7)  "ptch" LE(N)      7 = frozen (1 = not)
  N bytes:
    "mx@c" BE(16) BE(0) BE(dlst_offset)                   offsets from "mx@c"
    file bytes, back to back (patch JSON first, NUL-terminated)
    "dlst" BE(len) { "dire" BE(len) { type fnam sz32 of32 vers flag mdat } }*
  Each dire field is tag + BE(len incl. 8-byte header) + data; fnam is the
  NUL-terminated name padded to 4 bytes. A .mxo bundle becomes four entries:
  "<name>.mxo" (4 zero bytes), "<name>/zipfile" (zip of the bundle),
  "<name>/executable", "<name>/plist". node.script files get flag 8 (Max
  extracts them to a per-device folder); the patch itself gets flag 0x11.

Dependencies are the files in the .maxpat's folder that the patch names:
js/jsui/node.script/pic filenames and externals used as object classes.

Usage:
  python3 scripts/freeze_amxd.py m4l/NAM.maxpat m4l/NAM.amxd
"""

import io
import json
import os
import struct
import sys
import time
import zipfile

HFS_EPOCH_OFFSET = 2082844800  # seconds from 1904-01-01 to 1970-01-01
FILE_TYPES = {".js": b"TEXT", ".jsui": b"TEXT", ".json": b"TEXT", ".txt": b"TEXT",
              ".png": b"PNG ", ".jpg": b"JPEG", ".svg": b"svg "}
# Max writes this project block into frozen patches; amxdtype 'aaaa' = audio effect.
PROJECT = {
    "version": 1, "creationdate": 3871731238, "modificationdate": 3871731238,
    "viewrect": [0.0, 0.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
    "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": {}},
    "layout": {}, "searchpath": {}, "detailsvisible": 0, "amxdtype": 1633771873,
    "readonly": 0, "devpathtype": 0, "devpath": ".", "sortmode": 0, "viewmode": 0,
    "includepackages": 0,
}


def _field(tag, data):
    return tag + struct.pack(">I", 8 + len(data)) + data


def write_frozen(entries):
    """entries: [(name, type4, flag, mdat, data)] -> frozen .amxd bytes."""
    body, dirs, off = b"", b"", 16
    for name, ftype, flag, mdat, data in entries:
        fnam = name.encode() + b"\0"
        fnam += b"\0" * (-len(fnam) % 4)
        dirs += _field(b"dire", _field(b"type", ftype) + _field(b"fnam", fnam) +
                       _field(b"sz32", struct.pack(">I", len(data))) +
                       _field(b"of32", struct.pack(">I", off)) +
                       _field(b"vers", bytes(4)) + _field(b"flag", struct.pack(">I", flag)) +
                       _field(b"mdat", struct.pack(">I", mdat)))
        body += data
        off += len(data)
    payload = b"mx@c" + struct.pack(">III", 16, 0, off) + body + _field(b"dlst", dirs)
    return (b"ampf" + struct.pack("<I", 4) + b"aaaameta" + struct.pack("<II", 4, 7) +
            b"ptch" + struct.pack("<I", len(payload)) + payload)


def zip_bundle(path):
    """Zip a .mxo bundle the way Max's own frozen devices do: every entry
    (dirs too) deflated, sizes in the local headers. maxzlib can't read
    ditto's streamed entries (data descriptors) or its __MACOSX extras."""
    buf, parent = io.BytesIO(), os.path.dirname(path)
    with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED) as z:
        for d, dirs, files in os.walk(path):
            dirs.sort()
            for p in [d] + [os.path.join(d, f) for f in sorted(files)]:
                st = os.stat(p)
                name = os.path.relpath(p, parent) + ("/" if p == d else "")
                info = zipfile.ZipInfo(name, time.localtime(st.st_mtime)[:6])
                info.external_attr = st.st_mode << 16
                info.compress_type = zipfile.ZIP_DEFLATED
                z.writestr(info, b"" if p == d else open(p, "rb").read())
    return buf.getvalue()


def _mdat(path):
    return int(os.path.getmtime(path)) + HFS_EPOCH_OFFSET


def _strings(node):
    if isinstance(node, dict):
        for v in node.values():
            yield from _strings(v)
    elif isinstance(node, list):
        for v in node:
            yield from _strings(v)
    elif isinstance(node, str):
        yield node


def dependency_entries(doc, src_dir):
    tokens = {tok for s in _strings(doc) for tok in s.split()}
    node_scripts = {b["box"]["text"].split()[1] for b in doc["patcher"]["boxes"]
                    if b["box"].get("text", "").startswith("node.script ")}
    entries = []
    for fname in sorted(os.listdir(src_dir)):
        path = os.path.join(src_dir, fname)
        stem, ext = os.path.splitext(fname)
        if ext == ".mxo" and stem in tokens:
            mdat, zdata = _mdat(path), zip_bundle(path)
            entries += [
                (fname, b"iLaX", 0, mdat, bytes(4)),
                (stem + "/zipfile", bytes(4), 0, mdat, zdata),
                (stem + "/executable", bytes(4), 0, mdat,
                 open(os.path.join(path, "Contents", "MacOS", stem), "rb").read()),
                (stem + "/plist", bytes(4), 0, mdat,
                 open(os.path.join(path, "Contents", "Info.plist"), "rb").read()),
            ]
        elif fname in tokens and os.path.isfile(path):
            if ext not in FILE_TYPES:
                sys.exit(f"freeze_amxd: don't know the Max file type for {fname}")
            entries.append((fname, FILE_TYPES[ext], 8 if fname in node_scripts else 0,
                            _mdat(path), open(path, "rb").read()))
    return entries


def freeze(maxpat_path, amxd_path):
    doc = json.load(open(maxpat_path))
    doc["patcher"]["project"] = PROJECT
    patch = json.dumps(doc, indent=4).encode() + b"\0"
    name = os.path.splitext(os.path.basename(amxd_path))[0] + ".amxd"
    deps = dependency_entries(doc, os.path.dirname(os.path.abspath(maxpat_path)))
    data = write_frozen([(name, b"JSON", 0x11, _mdat(maxpat_path), patch)] + deps)
    with open(amxd_path, "wb") as f:
        f.write(data)
    print(f"Froze {amxd_path} ({len(data)} bytes) embedding: "
          + ", ".join(n for n, t, *_ in deps if t != bytes(4)))


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("Usage: freeze_amxd.py source.maxpat dest.amxd")
    freeze(sys.argv[1], sys.argv[2])
