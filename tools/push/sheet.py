#!/usr/bin/env python3
"""Stack Push screenshots into one PNG: sheet.py out.png a.png b.png ...  (or --distinct <dir> out.png:
every visually distinct frame of a usbtap --rec dump)."""
import glob, sys
from PIL import Image, ImageChops, ImageStat

args = sys.argv[1:]
if args[0] == '--distinct':
    fs, out, prev, keep = sorted(glob.glob(args[1] + '/frame-*.png')), args[2], None, []
    for f in fs:
        im = Image.open(f).convert('RGB')
        if prev is None or sum(ImageStat.Stat(ImageChops.difference(im, prev)).mean) > 6:
            keep.append(im); prev = im
else:
    out, keep = args[0], [Image.open(f).convert('RGB') for f in args[1:]]
sheet = Image.new('RGB', (960, 170 * len(keep)), (90, 0, 90))
for i, im in enumerate(keep): sheet.paste(im, (0, i * 170))
sheet.save(out)
print(out, len(keep), 'frames')
