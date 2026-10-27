# Code review — NAM (CombinedOnly), 2026-10-27

Scope: working tree at a5b8cca plus uncommitted changes (nam_loader.js, nam_state.js,
build_nam_maxpat.py, build_nam.sh, freeze_amxd.py). Read-only; nothing run in Max/Live.

Tests at review time: test_nam_loader 45/45, test_banks 2/2, test_validate_maxpat 8/8,
test_freeze_amxd pass, **test_push_name_patch 3 fail** (NAM.amxd is now frozen `mx@c`;
the module is dead code, see J8).

Confidence: H = verified in code, M = likely, L = possible.

## C++ externals (external_src/)

| # | Where | Defect | Failure | Conf |
|---|---|---|---|---|
| C1 | nam~.cpp:273-274, irconv~.cpp:276-277 | `delete old` model/convolver inside `perform64` | Big heap frees on the audio thread → dropout on every model/IR change during playback | H |
| C2 | nam~.cpp:228-244, 262 | Model never gets `Reset(sr, maxBlock)` / `ResetAndPrewarm`; `nam_reset` is a no-op | Buffers sized for NAM default 4096; no prewarm → transient on load; block > 4096 overruns | H (missing call), M (impact) |
| C3 | nam~.cpp, irconv~.cpp | No sample-rate handling: `GetExpectedSampleRate` and IR buffer SR never checked | 48 k model at 44.1/96 k: wrong tone, silently | H |
| C4 | namtone~.cpp:288-307, namgate_trigger~.cpp:257-283 | Params applied from a clock (scheduler thread) while `Process` runs on the audio thread; `TriggerParams` is a multi-field struct copy | Torn gate params / coefficient recompute mid-block → clicks; comment claims Max serialises these, which isn't true in Live | M |
| C5 | nam~.cpp:357-406 | Worker `std::thread` calls `object_error`/`clock_delay` and writes `mErrorMsg` that the clock reads; second `load` joins the previous worker on the main thread | Race on the error string; UI stalls while a big model parses (comment says it does not block) | M |
| C6 | namgate_trigger~.cpp:186-219 | `GetGainReductionDB()` returns a nested vector by value every block; NAM gate resizes on block-size change | Allocation on the audio thread every block | H |
| C7 | nam~.cpp:268-271 | No NaN/limit guard on model output or loudness gain | One NaN latches in recurrent state; only bypass recovers | L |
| C8 | nam~.cpp:331, irconv~.cpp:319 | Error sent as `outlet_anything(<whole message as selector>)` | Downstream `route`/`prepend` see a junk selector | M |

## JS (m4l/)

| # | Where | Defect | Failure | Conf |
|---|---|---|---|---|
| J1 | nam_loader.js:603 | IR folders list `.wav` only; drop and strip paths accept `.aif/.aiff` | `.aif` IRs never show in categories; restored `.aif` always falls back to "single item" | H |
| J2 | nam_loader.js:737, 836, 869 (`_showSingleItem`) | Menu reduced to one item but `nam_models`/`ir_files`/`selected_*` left at the folder list | Re-picking item 0 loads the folder's first file, not the dropped one; next/prev jump from a stale index | M |
| J3 | nam_loader.js:790 | `_startup_phase` cleared by `rehydrate()` (fixed 1000 ms delay), not by live.drop restore completing | On a slow set load a late live.drop restore is treated as a user drop → wrong model + clobbered menu. Test 15 simulates the order, so it can't catch this | M |
| J4 | nam_loader.js:100-132 | Hard caps: `Model0..13`, `IRFile0..4`; no guard on category index. ModelN clamp compares against the *active* category's length | >14 NAM or >5 IR categories → no Push slot, console-only error | M |
| J5 | nam_state.js:21-26, 54-62 | One global `~/Documents/NAM/nam_state.json` with a shared `.tmp` name for every instance | Two instances saving together → `renameSync` ENOENT, save lost; roots/relpath last-writer-wins | M |
| J6 | nam_loader.js:67-79 | `_abspathToRelpath` filename fallback takes the first match across categories | Same filename in two categories → wrong category shown, next select reloads from the wrong folder | M |
| J7 | nam_loader.js:406-435, 515-522 | A1/A2/cab tags from substring/regex on the first 32 KB, read twice per file per category change | Mis-tags on matching text; UI stall in large folders | L |
| J8 | push_name_patch.js | Not wired into any build or patch; `JSON.parse` throws on frozen amxd (no corruption) | Its 3 failing tests are dead-code tests. Delete module + test | H |

## Build tooling (scripts/, *.sh)

| # | Where | Defect | Failure | Conf |
|---|---|---|---|---|
| B1 | build_nam_maxpat.py:41-115 | Push `parameter_enum` lists baked from the build machine's `~/Documents/NAM/{Models,IRs}` | Adding a folder reshuffles indices (already in the diff: Model0-12) → saved sets/automation point at the wrong model; on another machine enums ship as `[""]` | H |
| B2 | update_nam.sh, build_nam.sh (no flag) | Default build overwrites the frozen NAM.amxd with an unfrozen one | Device only works next to its `.mxo`/js folder; no warning | H |
| B3 | update_nam.sh | No `set -e`, no `cd`, skips the validator | Generator failure still packs a stale `.maxpat`; wrong cwd breaks it. `build_nam.sh` covers it; delete this script | H |
| B4 | freeze_amxd.py:98-120 | Dependencies that are missing from m4l/ are skipped silently; `.mxo` not checked against sources/arch | Freeze "succeeds" without `nam~.mxo`; arm64-only bundles break Intel Live | H / M |
| B5 | validate_maxpat.py:62-72 | Checks longname uniqueness only | Shortname `IR` is duplicated (IR Section toggle, IR blend dial), and the validator passes | H |
| B6 | build_nam_maxpat.py (hidden Model*/IRFile* menus) | 34 hidden menus are automatable (no `parameter_invisible`) | They clutter the automation and MIDI-map lists | M |
| B7 | build_nam_maxpat.py:1173 | `waveform~ buffername ---ir_display`: `---` expansion in a saved attribute is unverified | IR waveform blank in Live if it isn't expanded | L |
| B8 | pattr_nam_relpath / pattr_ir_relpath | Orphan boxes after the nodestate change | Dead boxes | H |

## Suggested order

1. C1 + C2 + C3: move deletes off the audio thread (hand old pointers back to the clock),
   `ResetAndPrewarm(sr, maxvectorsize)` on the worker before staging, and warn when SR differs.
2. B1: decouple Push enums from the build machine, or at least make the build fail loudly on an empty library.
3. J1, B5, B2/B3, J8: small, mechanical fixes.
4. J2/J3/J5: need a run in Live to confirm before changing.
