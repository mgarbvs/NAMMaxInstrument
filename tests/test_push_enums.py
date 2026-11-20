#!/usr/bin/env python3
"""Push category menus baked at build time must line up with nam_loader.js's runtime list."""
import os, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(HERE), "scripts"))
import build_nam_maxpat as b


def test_loose_root_files_become_first_category():
    with tempfile.TemporaryDirectory() as nam, tempfile.TemporaryDirectory() as ir:
        for d in ("Cab A", "Cab B"):
            os.makedirs(os.path.join(ir, d))
            open(os.path.join(ir, d, d + " mic.wav"), "w").close()
        open(os.path.join(ir, "loose.wav"), "w").close()
        os.makedirs(os.path.join(nam, "Amps"))
        open(os.path.join(nam, "Amps", "x.nam"), "w").close()
        b.NAM_ROOT, b.IR_ROOT = nam, ir
        e = b._build_push_enums()
        assert e["ir_cat_idx"] == ["root", "Cab A", "Cab B"]
        assert e["IRFile0"] == ["loose"] and e["IRFile1"] == ["Cab A mic"]
        assert e["nam_cat_idx"] == ["Amps"]   # no loose .nam -> no root entry


if __name__ == "__main__":
    test_loose_root_files_become_first_category()
    print("ok")
