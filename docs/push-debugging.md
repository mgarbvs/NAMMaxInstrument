# Debugging the Push 3 screen (nam_push_view.js)

How to change and check what NAM draws on a Push 3, from fastest check to slowest.
Work down the ladder and stop at the first rung that answers your question.

| Rung | Answers | Time | Needs |
|---|---|---|---|
| 1. Unit tests | Logic: styles, wrap, EQ maths, IR envelope, category lists | 1 s | node, python |
| 2. Max preview | Does the drawing code run, and roughly how does it look? | 10 s | standalone Max |
| 3. Virtual Push | The real Push screen, driven by script, with Live's own labels and dials | 2 min per device change | Live 13 Beta, push3-max-lab built |
| 4. Real-Push tap | Exactly what the hardware got, while a person plays it | as long as the person plays | the Push, a person |
| 5. Hardware look | Feel: encoder speed, brightness, colour on the actual glass | - | a person |

## Rendering rules (measured on a Push 3, Live 13 Beta, 2026-11-20)

Break one of these and the screen looks "funky". They are not in Ableton's docs.

- **The Push adds our picture's light to its own background and ignores per-pixel alpha.**
  Black is invisible and nothing can darken Live's background. So `draw()` first fills
  y 23..141 with opaque black (as Looplet does); translucent strokes then blend onto that
  black inside MGraphics. A translucent stroke without the black fill shows at full brightness.
- **Live draws each parameter's name (y 25-34) and value (y 40-55) on top of the picture.**
  Custom graphics live in y 58..140. Native dials (`EncodersVisualStyle: Default`) sit at
  y 75-115 and also draw on top.
- **Fixed colours come out with red and blue swapped**; TrackColor-derived colours are right.
  Write constants as B,G,R (see `HOT`, `ACCENT` in nam_push_view.js).
- One 120 px column per encoder. Put each graphic under the encoder that drives it.
- Max 30 fps reach the screen; `draw()` runs at ~30 fps only while the device is viewed.

## Code gotchas that cost us time

- **The Live API is not ready at `loadbang`.** Start it from a `live.thisdevice` bang.
- `live.object` needs the Push id on its *right* inlet before `call request_view_state_change` does anything.
- A js `outlet(n)` above the declared `outlets = N` silently goes nowhere (the model names were "-" for that reason).
- The Push category menus are baked by `build_nam_maxpat.py`; their order must match
  `nam_loader.js _buildCategories` exactly (loose root files = first "root" category), or every
  category loads its neighbour. `tests/test_push_enums.py` guards this.
- Live loads the `.amxd` once. After a rebuild, restart Live (rung 3) or reload the device (rung 4).
- There is no Max console in the Live device for us. Use the **device debug log**: `touch
  ~/Documents/NAM/debug.on`, reload the device, and `~/Documents/NAM/debug.log` gets a line per
  category/model/IR selection, bank edit, rehydrate, and Push view change (`_dbg` in nam_loader.js,
  `dbg` in nam_push_view.js; nam_state.js writes the file). Add `_dbg(...)` calls where you need
  more; they cost nothing while debug.on is absent. `rm ~/Documents/NAM/debug.on` when done.

## 1. Unit tests

```sh
node tests/test_push_view.js && node tests/test_nam_loader.js && node tests/test_banks.js && python3 -m pytest -q tests
./build_nam.sh --freeze          # rebuild m4l/NAM.amxd
```

## 2. Max preview (no Live, no Push)

`tools/push/preview.js` includes the device script, fakes the parameter values, calls `draw()` for
each page and writes PNGs. It catches runtime errors (the Live device hides them) and shows layout.
It does not show Live's labels or the Push's blending, and red/blue look swapped (rule 3).

```sh
mkdir -p /tmp/nam-push-preview && cp tools/push/* m4l/nam_push_view.js /tmp/nam-push-preview/
P=/tmp/nam-push-preview/run-$(date +%s).maxpat; cp /tmp/nam-push-preview/preview.maxpat $P   # new name each run
open -g -a /Applications/Max.app $P; sleep 6
python3 tools/push/sheet.py /tmp/nam-push-preview/all.png /tmp/nam-push-preview/{nam,tone}*.png
```

## Rungs 3-4 via MCP (preferred)

The `pushtest` MCP server (`~/Documents/MCP/pushtest-mcp`, registered for all projects) wraps
rungs 3 and 4 and returns the Push screen as images:

| Tool | Does |
|---|---|
| `push_start(set_path, goto)` | Virtual Push with that set; `goto` actions run once it's up (~70 s) |
| `push(actions)` | Same actions as vp.py below; all `snap`s come back stacked in one image |
| `push_restart()` | Quit without saving + start again: use after `./build_nam.sh --freeze` |
| `push_stop(save=False)` | Quit Live ("Don't Save"), real Push gets its MIDI ports back |
| `push_tap_start()` / `push_tap_frames()` | Record the real Push while a person plays / the distinct frames |
| `push_device_log()` | Tail of the device debug log |
| `push_screen()` | Current frame |

For NAM: `push_start("/Users/michael/Documents/Ableton12/Pusharound Project/live13_namtest.als",
["btn:22","wait:1","btn:110","wait:1","btn:102","wait:1","btn:20","wait:1.5"])`.
The shell recipes below are the same thing by hand.

## 3. Virtual Push (scripted, no hardware)

[push3-max-lab](https://github.com/Cardamien/push3-max-lab) runs a copy of Live whose Push helper
talks to a fake Push in Max. Live drives it exactly like the real one, and every screen frame lands
in `$USBFAKE_DIR/frame.bin`. The installed Live is never modified (the copy is an APFS clone).

**One-time setup** (checkout at `~/Documents/Projects/push3-max-lab`, already built for Live 13 Beta):
```sh
cd ~/Documents/Projects/push3-max-lab/virtual-push
LIVE_APP="/Applications/Ableton Live 13 Beta.app" ./build.sh tap   # again after every Live update
```
`run.sh` and `tap.sh` there are patched locally: `LIVE_APP` points at Live 13 Beta, and `run.sh`
passes its arguments to Live so it opens a set.

**Loop:**
```sh
# Quit any Live first. Start (Live needs ~70 s before the Push is driven):
export USBFAKE_DIR=/tmp/vpush; mkdir -p $USBFAKE_DIR
~/Documents/Projects/push3-max-lab/virtual-push/run.sh "/Users/michael/Documents/Ableton12/Pusharound Project/live13_namtest.als" &
# Show the NAM device (on 3-Audio), focus it, NAM page; then act and screenshot:
tools/push/vp.py btn:22 wait:1 btn:110 wait:1 btn:102 wait:1 btn:20 wait:1.5 snap:nam
tools/push/vp.py touch:6 turn:6:20 wait:0.6 snap:gate untouch:6 btn:21 wait:1 snap:tone
open $USBFAKE_DIR/*.png
```
After a rebuild: quit Live (`osascript -e 'tell application "Ableton Live 13 Beta" to quit'`),
answer its "Save changes?" on the Push with `vp.py btn:25` (Don't Save, keeps the test set clean),
wait for run.sh to exit, start again.

**Push MIDI cheat sheet** (all channel 1, sent as OSC `/midi` to UDP 7475 by vp.py):

| Control | MIDI | Notes |
|---|---|---|
| Encoders 1-8 | CC 71-78, relative (1 = +1, 127 = -1) | `turn:<0-7>:<ticks>`. List parameters need ~20-40 ticks per item; the first small turn is often swallowed |
| Encoder touch | note 0-7 on / off | `touch:<i>`, `untouch:<i>` |
| Device | CC 110 | |
| Upper display buttons | CC 102-109 | 102 focuses the device (bank tabs appear below) |
| Lower display buttons | CC 20-27 | bank tabs when the device is focused, tracks otherwise; 25 = "Don't Save" in the quit dialog |

`run.sh` gives a connected real Push's MIDI ports another model name for the session and restores
it when Live quits. Don't run the virtual Push and the tap at the same time.

## 4. Real-Push tap (a person plays, we see every frame)

```sh
export USBTAP_DIR=/tmp/push-tap; mkdir -p $USBTAP_DIR; touch $USBTAP_DIR/rec.on $USBTAP_DIR/rec.full
~/Documents/Projects/push3-max-lab/virtual-push/tap.sh &          # Live copy with the tapped helper
# ... person loads the device, plays, quits Live ...
python3 ~/Documents/Projects/push3-max-lab/virtual-push/usbtap/snap.py --rec $USBTAP_DIR/frames
python3 tools/push/sheet.py --distinct $USBTAP_DIR/frames /tmp/push-tap/sheet.png
```
`snap.py out.png` grabs just the current frame. Measure exact pixel colours on the frames when a
colour looks wrong (that is how the red/blue swap was found).

## 5. Hardware look

Ask the person about what pixels can't show: encoder speed, brightness, whether a texture reads as
texture or noise on the glass. Then commit.
