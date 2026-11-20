#!/usr/bin/env python3
"""Drive the virtual Push (push3-max-lab virtual-push/run.sh must be running).

  USBFAKE_DIR=<dir run.sh uses> PUSH_LAB=<push3-max-lab checkout> vp.py <cmd>...
  btn:<cc>  touch:<enc 0-7>  untouch:<enc>  turn:<enc>:<ticks>  wait:<sec>  snap:<name>  (PNG in USBFAKE_DIR)
See docs/push-debugging.md for the CC numbers."""
import socket, struct, sys, time, os, subprocess
def osc(addr, ints):
    def pad(b): return b + b'\0' * (4 - len(b) % 4)
    return pad(addr.encode()) + pad((',' + 'i' * len(ints)).encode()) + b''.join(struct.pack('>i', i) for i in ints)
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
def midi(*b): s.sendto(osc('/midi', list(b)), ('127.0.0.1', 7475)); time.sleep(0.03)
VP = os.environ['USBFAKE_DIR']
SNAP = os.path.join(os.environ.get('PUSH_LAB', os.path.expanduser('~/Documents/Projects/push3-max-lab')), 'virtual-push/usbtap/snap.py')
for c in sys.argv[1:]:
    k, *a = c.split(':')
    if k == 'btn': midi(0xB0, int(a[0]), 127); time.sleep(0.08); midi(0xB0, int(a[0]), 0)
    elif k == 'touch': midi(0x90, int(a[0]), 127)
    elif k == 'untouch': midi(0x80, int(a[0]), 0)
    elif k == 'turn':
        n = int(a[1])
        for _ in range(abs(n)): midi(0xB0, 71 + int(a[0]), 1 if n > 0 else 127)
    elif k == 'wait': time.sleep(float(a[0]))
    elif k == 'snap':
        subprocess.run(['python3', '-I', SNAP, os.path.join(VP, a[0] + '.png')], env=dict(os.environ, USBTAP_DIR=VP), check=True)
        print('snap', a[0])
