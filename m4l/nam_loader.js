// nam_loader.js — Max-JS file (js object). Folder enumeration and dropdown
// plumbing for NAM model files and cabinet IRs.
//
// Outlets:
//   0 — NAM category umenu      (clear / append <name> / set <idx>)
//   1 — NAM model umenu         (clear / append <name> / set <idx>)
//   2 — IR category umenu       (clear / append <name> / set <idx>)
//   3 — IR umenu                (clear / append <name> / set <idx>)
//   4 — nam~ load message       (load <abspath>)
//   5 — buffer~ ir_buf message  (replace <abspath>: read + resize to the file)
//   6 — status text             (set <message>)
//
// The Max JS runtime is ES5-ish — avoid arrow functions and `const`/`let`
// in the file-level scope. Functions named with no underscore prefix are
// exposed as message handlers (Max convention).

inlets = 1;
outlets = 9;
autowatch = 1;

var OUT_NAM_CAT  = 0;
var OUT_NAM_MODEL = 1;
var OUT_IR_CAT   = 2;
var OUT_IR       = 3;
var OUT_NAM_LOAD = 4;
var OUT_IR_LOAD  = 5;
var OUT_STATUS   = 6;
var OUT_IR_NORM  = 7;  // 0.12589 when IR loaded, 0.0 when not
var OUT_PUSH     = 8;  // "info <model> <ir>" for nam_push_view.js (Push screen)

var nam_root = "";
var ir_root = "";
var nam_categories = [];      // [ { name, abspath } ]
var nam_models = [];          // [ { name, abspath, origname, relpath } ]
var ir_categories = [];
var ir_files = [];            // [ { name, abspath, origname, relpath } ]
var selected_nam_cat = -1;
var selected_nam_model = -1;
var selected_ir_cat = -1;
var selected_ir_file = -1; // track for SR-change re-read
var trim_prefix_nam = 1;
var trim_prefix_ir  = 1;
var _patcher = null;

// Per-project persistence via live.drop (parameter_enable 1).
// On project load, Live restores the live.drop parameter and fires the saved
// absolute path through its outlet → load_dropped_nam/ir → stores it here.
// rehydrate() picks it up to sync the UI without re-loading the model.
var _startup_phase = true;
var _startup_nam_abspath = "";
var _startup_ir_abspath = "";
// Guard: setting a live.drop fires its outlet → load_dropped_nam/ir. When WE
// set it programmatically (mirroring the current selection), suppress that
// handler so it doesn't clear the model menu down to the single loaded file.
var _updating_live_drop = false;

function _updateLiveDrop(varname, abspath) {
    if (!_patcher) _patcher = this.patcher;
    var b = _patcher && _patcher.getnamed(varname);
    if (!b) return;
    _updating_live_drop = true;
    b.message("set", abspath);
    _updating_live_drop = false;
}

// Exact path first, then filename: Live copies a preset's files into
// User Library/Imported, so a restored live.drop path is usually a copy.
function _abspathToRelpath(cats, abspath, ext) {
    var base = abspath.slice(abspath.lastIndexOf("/") + 1);
    var byName = "";
    for (var i = 0; i < cats.length; i++) {
        var files = listFilesByExt(cats[i].abspath, ext);
        for (var j = 0; j < files.length; j++) {
            if (files[j].abspath === abspath) {
                return cats[i].name + "/" + files[j].name;
            }
            if (!byName && files[j].name === base) byName = cats[i].name + "/" + files[j].name;
        }
    }
    return byName;
}

// Show a file that isn't in the library as the menu's only entry.
function _showSingleItem(outIdx, abspath, extRe) {
    var name = abspath.slice(abspath.lastIndexOf("/") + 1).replace(extRe, "");
    outlet(outIdx, "clear");
    outlet(outIdx, "append", name);
    outlet(outIdx, "set", 0);
    return name;
}

// LiveAPI observers for Push 3 out-of-range clamping.
// .observe() is not available in this Max JS context; use .property = "value".
// Function-object form required (string-name form gives "invalid path").
var _lapi_obs   = {};  // varname → LiveAPI observer
var _lapi_guard = {};  // varname → bool (re-entrancy guard)

function _pobs_nam_cat(args)    { _pobs_clamp("nam_cat_idx",   args); }
function _pobs_ir_cat(args)     { _pobs_clamp("ir_cat_idx",    args); }
// Per-category NAM model observers (Max JS requires named function refs for LiveAPI callbacks)
function _pobs_Model0(args)     { _pobs_clamp("Model0",  args); }
function _pobs_Model1(args)     { _pobs_clamp("Model1",  args); }
function _pobs_Model2(args)     { _pobs_clamp("Model2",  args); }
function _pobs_Model3(args)     { _pobs_clamp("Model3",  args); }
function _pobs_Model4(args)     { _pobs_clamp("Model4",  args); }
function _pobs_Model5(args)     { _pobs_clamp("Model5",  args); }
function _pobs_Model6(args)     { _pobs_clamp("Model6",  args); }
function _pobs_Model7(args)     { _pobs_clamp("Model7",  args); }
function _pobs_Model8(args)     { _pobs_clamp("Model8",  args); }
function _pobs_Model9(args)     { _pobs_clamp("Model9",  args); }
function _pobs_Model10(args)    { _pobs_clamp("Model10", args); }
function _pobs_Model11(args)    { _pobs_clamp("Model11", args); }
function _pobs_Model12(args)    { _pobs_clamp("Model12", args); }
function _pobs_Model13(args)    { _pobs_clamp("Model13", args); }
// Per-category IR file observers
function _pobs_IRFile0(args)    { _pobs_clamp("IRFile0", args); }
function _pobs_IRFile1(args)    { _pobs_clamp("IRFile1", args); }
function _pobs_IRFile2(args)    { _pobs_clamp("IRFile2", args); }
function _pobs_IRFile3(args)    { _pobs_clamp("IRFile3", args); }
function _pobs_IRFile4(args)    { _pobs_clamp("IRFile4", args); }

function _pobs_clamp(varname, args) {
    if (_lapi_guard[varname] || !args || args[0] !== "value") return;
    var v = parseInt(args[1], 10);
    var cnt;
    if (varname === "nam_cat_idx") {
        cnt = nam_categories.length;
    } else if (varname === "ir_cat_idx") {
        cnt = ir_categories.length;
    } else if (varname.slice(0, 5) === "Model") {
        cnt = nam_models.length;   // only fires when this is the live.banks-active category
    } else if (varname.slice(0, 6) === "IRFile") {
        cnt = ir_files.length;
    } else {
        return;
    }
    if (isNaN(v) || cnt === 0 || v < cnt) return;
    var c = cnt - 1;
    _lapi_guard[varname] = true;
    _lapi_obs[varname].set("value", c);
    _lapi_guard[varname] = false;
    if (varname === "nam_cat_idx")              select_nam_cat_by_push(c);
    else if (varname === "ir_cat_idx")          select_ir_cat_by_push(c);
    else if (varname.slice(0, 5) === "Model")   select_nam_model_by_push(c);
    else                                        select_ir_file_by_push(c);
}

var _pobs_cbfns = {
    "nam_cat_idx":  _pobs_nam_cat,
    "ir_cat_idx":   _pobs_ir_cat,
    "Model0":  _pobs_Model0,  "Model1":  _pobs_Model1,  "Model2":  _pobs_Model2,
    "Model3":  _pobs_Model3,  "Model4":  _pobs_Model4,  "Model5":  _pobs_Model5,
    "Model6":  _pobs_Model6,  "Model7":  _pobs_Model7,  "Model8":  _pobs_Model8,
    "Model9":  _pobs_Model9,  "Model10": _pobs_Model10, "Model11": _pobs_Model11,
    "Model12": _pobs_Model12, "Model13": _pobs_Model13,
    "IRFile0": _pobs_IRFile0, "IRFile1": _pobs_IRFile1, "IRFile2": _pobs_IRFile2,
    "IRFile3": _pobs_IRFile3, "IRFile4": _pobs_IRFile4,
};

function _setupPushObs(varname, shortname) {
    if (!_pobs_cbfns[varname]) return;
    try {
        var dev = new LiveAPI("this_device");
        var n   = dev.getcount("parameters");
        for (var i = 0; i < n; i++) {
            var p = new LiveAPI("this_device parameters " + i);
            if (String(p.get("name")) === shortname) {
                _lapi_guard[varname] = false;
                _lapi_obs[varname] = new LiveAPI(_pobs_cbfns[varname], "this_device parameters " + i);
                _lapi_obs[varname].property = "value";
                _dbg("push obs OK:", varname, "param[" + i + "]");
                return;
            }
        }
        _dbg("push obs NOT FOUND:", varname + "/" + shortname);
    } catch(e) {
        post("push obs ERR: " + varname + " " + e + "\n");
    }
}

var _obs_task = null;
var _banks_created = false;  // set by _populateBanks(); guards against double-populate

function _setupAllPushObs() {
    _setupPushObs("nam_cat_idx", "NamCat");
    _setupPushObs("ir_cat_idx",  "IRCat");
    for (var mi = 0; mi < 20; mi++) {
        var mvn = "Model" + mi;
        if (!_pobs_cbfns[mvn]) break;
        _setupPushObs(mvn, mvn);
    }
    for (var fi = 0; fi < 10; fi++) {
        var fvn = "IRFile" + fi;
        if (!_pobs_cbfns[fvn]) break;
        _setupPushObs(fvn, fvn);
    }
    // Params are registered by now — populate banks if init_banks() hasn't yet.
    _populateBanks();
}

// ─── live.banks messaging ─────────────────────────────────────────────────────
// Bank 0 (NAM) is baked into the saved device as patcher.parameters.parameterbanks
// (see build_nam_maxpat.py). It therefore exists with bank_count > 0 the instant
// Live loads the device — before this JS runs — so Push shows the curated bank on
// first load instead of one column per hidden shadow param. We must NOT send 'new'
// here: 'new 0' on an already-occupied index inserts and pushes the baked bank to
// index 1, producing a spurious second page.
//   _populateBanks() at init_banks() (10ms after live.thisdevice): uses 'edit' to
//     point slots 1/4 at the model/file param for the current (possibly rehydrated)
//     category. Editing the existing baked bank is safe — no insert.
// _sendBanksEdit() is called on every category change to update the active slot.

function _sendBanksEdit(bankId, slotIdx, paramName) {
    _dbg("banks edit", bankId, slotIdx, paramName);
    if (!_patcher) _patcher = this.patcher;
    var b = _patcher && _patcher.getnamed("live_banks");
    if (!b) return;
    b.message("edit", bankId, "-", slotIdx, paramName);
}

function _populateBanks() {
    if (_banks_created) return;
    if (!_patcher) _patcher = this.patcher;
    var b = _patcher && _patcher.getnamed("live_banks");
    if (!b) { post("live_banks NOT FOUND\n"); return; }
    var catN = (selected_nam_cat >= 0) ? selected_nam_cat : 0;
    var irN  = (selected_ir_cat  >= 0) ? selected_ir_cat  : 0;
    // Banks 0 (NAM) and 1 (Tone) are both baked into the device
    // (parameterbanks). Bank 1 is a static tone-stack/levels page — the JS
    // never touches it. Only bank 0's model/IR slots are swapped per category,
    // via 'edit' (never 'new', which would insert and shift bank 1).
    b.message("edit", 0, "NAM", 0, "NAM Cat", 1, "NAM Model " + catN, 2, "NAM Dry/Wet", 3, "IR Cat", 4, "IR File " + irN);
    b.message("edit", 0, "-", 5, "IR Dry/Wet", 6, "Noise Gate Threshold", 7, "Noise Gate On");
    _banks_created = true;
    _dbg("live_banks populated: NAM=Model" + catN);
    b.message("getcount");
    b.message("getname", 0);
}

// Called from patch 10ms after live.thisdevice — params are registered by then.
function init_banks() {
    _populateBanks();
}


// Helper: set the value of a hidden live.menu by varname via patcher.getnamed.
// Used to mirror model/file index to the per-category shadow menu without needing
// a receive/prepend-set chain in the patch.
// Opt-in trace (touch ~/Documents/NAM/debug.on, reload): nam_state.js writes debug.log.
// Off until rehydrate says ~/Documents/NAM/debug.on exists: sending dbg to
// node.script before it is ready warns in the Max console.
var _debug = false;
function _dbg() { if (_debug) _sendState("dbg", arrayfromargs(arguments).join(" ")); }

function _pushInfo() {
    var m = nam_models[selected_nam_model], f = ir_files[selected_ir_file];
    var nc = nam_categories[selected_nam_cat], ic = ir_categories[selected_ir_cat];
    outlet(OUT_PUSH, "info", m ? m.name : "-", f ? f.name : "-", nc ? nc.name : "", ic ? ic.name : "");
    // neighbours for the Push browse list: "nav <model i> <prev> <next> <cat i> <prev> <next>"
    function nb(list, i, d) { var x = list[i + d]; return x ? x.name : "-"; }
    outlet(OUT_PUSH, "nav", selected_nam_model, nb(nam_models, selected_nam_model, -1), nb(nam_models, selected_nam_model, 1),
           selected_nam_cat, nb(nam_categories, selected_nam_cat, -1), nb(nam_categories, selected_nam_cat, 1));
}

function _setPushMenuValue(varname, idx) {
    if (!_patcher) _patcher = this.patcher;
    var b = _patcher && _patcher.getnamed(varname);
    if (b) b.message("set", idx);
}

function loadbang() {
    _patcher = this.patcher;
    outlet(OUT_IR_NORM, 1.0);  // pass-through until an IR file is loaded
    // Bank 0 (NAM) is baked into the device (parameterbanks) — no 'new' needed.
    // _populateBanks() (init_banks, +10ms) edits slots 1/4 for the live category.
    // LiveAPI("this_device") is not available at loadbang time — defer observers.
    _obs_task = new Task(_setupAllPushObs, this);
    _obs_task.schedule(1500);
}

function _coverNamDrop() {
    if (!_patcher) _patcher = this.patcher;
    var drop = _patcher && _patcher.getnamed("nam_live_drop");
    if (drop) { drop.message("legend", ""); drop.message("bordercolor", 0, 0, 0, 0); }
}
function _coverIrDrop() {
    if (!_patcher) _patcher = this.patcher;
    var drop = _patcher && _patcher.getnamed("ir_live_drop");
    if (drop) { drop.message("legend", ""); drop.message("bordercolor", 0, 0, 0, 0); }
}

// ─── Path conversion ──────────────────────────────────────────────────

// macOS opendialog returns "VolumeName:/path" — convert to /Volumes/VolumeName/path.
// Windows: "C:/path" or "C:\path" — normalize slashes only.
function maxPathToPosix(p) {
    if (!p) return p;
    if (typeof p !== "string") p = String(p);
    if (typeof _PLATFORM !== "undefined" && _PLATFORM === "win32") {
        return p.replace(/\\/g, "/").replace(/\/$/, "");
    }
    var colonIdx = p.indexOf(":");
    if (colonIdx !== -1 && p.charAt(colonIdx + 1) === "/") {
        var volumeName = p.slice(0, colonIdx);
        var rest = p.slice(colonIdx + 1).replace(/\/$/, "");
        return "/Volumes/" + volumeName + rest;
    }
    return p.replace(/\/$/, "");
}

// ─── Folder enumeration helpers ──────────────────────────────────────

// Build the category list for a root path.  If any loose files with the
// given extension sit directly in the root, a synthetic "root" entry is
// prepended so they are reachable without reorganising the library.
function _buildCategories(rootPath, ext) {
    var cats = listSubdirs(rootPath);
    if (listFilesByExt(rootPath, ext).length > 0) {
        cats = [{ name: "root", abspath: rootPath }].concat(cats);
    }
    return cats;
}

function listSubdirs(absPath) {
    var out = [];
    if (typeof Folder !== "function") return out;
    var f = new Folder(absPath);
    f.typelist = ["fold"];
    while (!f.end) {
        var name = f.filename;
        if (name && name.charAt(0) !== ".") {
            out.push({ name: name, abspath: joinPath(absPath, name) });
        }
        f.next();
    }
    f.close();
    out.sort(byName);
    return out;
}

function listFilesByExt(absPath, ext) {
    var out = [];
    if (typeof Folder !== "function") return out;
    var f = new Folder(absPath);
    while (!f.end) {
        var name = f.filename;
        if (name && name.charAt(0) !== "." && endsWith(name.toLowerCase(), ext)) {
            out.push({ name: name, abspath: joinPath(absPath, name) });
        }
        f.next();
    }
    f.close();
    out.sort(byName);
    return out;
}

function joinPath(a, b) {
    if (!a) return b;
    if (a.charAt(a.length - 1) === "/") return a + b;
    return a + "/" + b;
}

function endsWith(s, suffix) {
    return s.length >= suffix.length && s.slice(s.length - suffix.length) === suffix;
}

function byName(a, b) {
    if (a.name < b.name) return -1;
    if (a.name > b.name) return 1;
    return 0;
}

// ─── Display-name helpers ─────────────────────────────────────────────
// Strip extension and trim shared prefix so "IR Collection - C414 - Cap.wav"
// becomes "C414 - Cap" when all files in a folder share "IR Collection - ".

function _commonPrefix(strs) {
    if (strs.length === 0) return "";
    var p = strs[0];
    for (var i = 1; i < strs.length; i++) {
        var j = 0;
        while (j < p.length && j < strs[i].length && p[j] === strs[i][j]) j++;
        p = p.slice(0, j);
        if (!p) return "";
    }
    return p;
}

function _trimToWordBound(s) {
    var i = s.length;
    while (i > 0 && s[i - 1] !== " ") i--;
    return s.slice(0, i);
}

// rawFiles: [{ name, abspath }] from listFilesByExt
// Returns  [{ name (display), abspath, origname (raw filename) }]
function _makeDisplayFiles(rawFiles, stripExtRe, trimFlag) {
    var noext = [];
    for (var i = 0; i < rawFiles.length; i++) {
        noext.push(rawFiles[i].name.replace(stripExtRe, ""));
    }
    var prefix = (trimFlag && rawFiles.length > 1)
        ? _trimToWordBound(_commonPrefix(noext))
        : "";
    var out = [];
    for (var i = 0; i < rawFiles.length; i++) {
        var display = prefix.length > 0
            ? noext[i].slice(prefix.length).replace(/^[\s\-_]+/, "")
            : noext[i];
        out.push({ name: display || noext[i], abspath: rawFiles[i].abspath, origname: rawFiles[i].name });
    }
    return out;
}

// ─── NAM architecture tag (A1 vs A2, from model contents) ─────────────
// WaveNet .nam layers carry "gated" (A1) or "gating_mode" (A2). The config
// block precedes the big weights arrays, so the marker lands early — deepest
// seen in a real library is ~10KB; 32KB is safe margin. Read the head only,
// not the whole (often multi-MB) file.

function _archFromHead(head) {
    if (!head) return "";
    if (head.indexOf('"gating_mode"') !== -1) return "A2";
    if (head.indexOf('"gated"') !== -1) return "A1";
    return "";  // non-WaveNet or unknown
}

// Returns "A2" / "A1" / "". Detection must never block loading, so any read
// error yields "". File is undefined under Node tests → guard returns "".
function _namArch(abspath) {
    if (typeof File !== "function") return "";
    var f = null;
    try {
        f = new File(abspath, "read");
        if (!f.isopen) return "";
        return _archFromHead(f.readstring(32768));
    } catch (e) {
        return "";
    } finally {
        if (f && f.isopen) f.close();
    }
}

// ─── NAM cabinet tag (baked-in cab, from model metadata) ──────────────
// metadata.gear_type of "amp_cab" or "amp_pedal_cab" means the capture
// already includes a cabinet — loading a separate IR would double up cab
// coloring. Optional/author-supplied: most models omit metadata entirely,
// so absence means "unknown", not "amp only".

function _gearTypeFromHead(head) {
    if (!head) return "";
    var m = head.match(/"gear_type"\s*:\s*"([^"]*)"/);
    return m ? m[1] : "";
}

function _hasBakedCab(gearType) {
    return gearType === "amp_cab" || gearType === "amp_pedal_cab";
}

// Same head-read/error-safe contract as _namArch.
function _namHasCab(abspath) {
    if (typeof File !== "function") return false;
    var f = null;
    try {
        f = new File(abspath, "read");
        if (!f.isopen) return false;
        return _hasBakedCab(_gearTypeFromHead(f.readstring(32768)));
    } catch (e) {
        return false;
    } finally {
        if (f && f.isopen) f.close();
    }
}

// ─── NAM stereo tag (2 output channels, from model config) ───────────
// Output count is the last out_channels/head_size in the first config, before
// the first "weights" (Linear/LSTM/ConvNet: config.out_channels; WaveNet: the
// last layer head or post-head). head1x1 is internal to a layer, so skip it.

function _isStereoHead(head) {
    if (!head) return false;
    var w = head.indexOf('"weights"');
    var cfg = (w === -1 ? head : head.slice(0, w)).replace(/"head1x1"\s*:\s*\{[^}]*\}/g, "");
    var re = /"(?:out_channels|head_size)"\s*:\s*(\d+)/g, m, last = "";
    while ((m = re.exec(cfg))) last = m[1];
    return last === "2";
}

// Same head-read/error-safe contract as _namArch.
function _namIsStereo(abspath) {
    if (typeof File !== "function") return false;
    var f = null;
    try {
        f = new File(abspath, "read");
        if (!f.isopen) return false;
        return _isStereoHead(f.readstring(32768));
    } catch (e) {
        return false;
    } finally {
        if (f && f.isopen) f.close();
    }
}

// ─── Umenu population ─────────────────────────────────────────────────
// The category/model/IR menus are umenu (not live.menu) for the computer UI.
// Push 3 uses hidden live.menu shadows (enum, "1"…"100" initial).
// _syncPushNames sends _parameter_range with exactly N actual names, changing
// the Max-internal count from 100 to N. The LiveAPI observers in loadbang()
// intercept out-of-range values (which the N-item live.menu would silently
// discard) and clamp them via LiveAPI.set("value"), restoring the Push 3
// feedback loop that teaches it the effective upper bound.

// Send _parameter_range with the actual N item names (count change 100→N).
function _syncPushNames(varname, items) {
    if (!_patcher) _patcher = this.patcher;
    var b = _patcher && _patcher.getnamed(varname);
    if (!b || items.length === 0) return;
    var names = [];
    for (var i = 0; i < items.length; i++) names.push(items[i].name || "");
    Function.prototype.apply.call(b.message, b, ["_parameter_range"].concat(names));
}

function fillMenu(outIdx, items, selectIdx) {
    outlet(outIdx, "clear");
    for (var i = 0; i < items.length; i++) {
        outlet(outIdx, "append", items[i].name);
    }
    if (items.length > 0) {
        var idx = (selectIdx >= 0 && selectIdx < items.length) ? selectIdx : 0;
        outlet(outIdx, "set", idx);
    }
}

// Send to this device's nam_state.js. Not messnamed: that's global in Live,
// so every NAM instance (and NAMPreamp) would receive it.
function _sendState(selector, value) {
    if (!_patcher) _patcher = this.patcher;
    var b = _patcher && _patcher.getnamed("nodestate");
    if (b) b.message(selector, value);
}


function setStatus(msg) {
    outlet(OUT_STATUS, "set", msg);
}

// ─── Handlers: NAM root + selection ───────────────────────────────────

// _populate_nam_models / _populate_ir_files fill the model/IR arrays and
// menus without triggering a load. select_nam_category / select_ir_category
// call them then auto-load index 0. rehydrate calls them directly so it can
// load the exact saved index without a redundant index-0 load first.

function _populate_nam_models(idx) {
    idx = parseInt(idx, 10);
    if (isNaN(idx) || idx < 0 || idx >= nam_categories.length) return;
    selected_nam_cat = idx;
    _setPushMenuValue("nam_cat_idx", idx);
    _sendBanksEdit(0, 1, "NAM Model " + idx);
    var cat = nam_categories[idx];
    var raw = listFilesByExt(cat.abspath, ".nam");
    nam_models = _makeDisplayFiles(raw, /\.nam$/i, trim_prefix_nam);
    for (var i = 0; i < nam_models.length; i++) {
        nam_models[i].relpath = cat.name + "/" + nam_models[i].origname;
        var arch = _namArch(nam_models[i].abspath);
        if (arch) nam_models[i].name = nam_models[i].name + " [" + arch + "]";
        if (_namHasCab(nam_models[i].abspath)) nam_models[i].name = nam_models[i].name + " [+CAB]";
        if (_namIsStereo(nam_models[i].abspath)) nam_models[i].name = nam_models[i].name + " [stereo]";
    }
    if (nam_models.length === 0) {
        outlet(OUT_NAM_MODEL, "clear");
        setStatus("No .nam files in " + cat.name);
        return;
    }
    fillMenu(OUT_NAM_MODEL, nam_models, 0);
}

function set_nam_root() {
    var raw = arrayfromargs(arguments).join(" ");
    var p = maxPathToPosix(raw);
    if (!p) { setStatus("error: empty NAM root"); return; }
    nam_root = p;
    nam_categories = _buildCategories(p, ".nam");
    _syncPushNames("nam_cat_idx", nam_categories);
    if (nam_categories.length === 0) {
        setStatus("No category subfolders in NAM root");
        outlet(OUT_NAM_CAT, "clear");
        outlet(OUT_NAM_MODEL, "clear");
        return;
    }
    fillMenu(OUT_NAM_CAT, nam_categories, 0);
    selected_nam_cat = 0;
    select_nam_category(0);
}

function select_nam_category(idx) {
    _dbg("nam category", idx, "| now cat", selected_nam_cat, "sel", selected_nam_model);
    idx = parseInt(idx, 10);
    if (isNaN(idx) || idx < 0 || idx >= nam_categories.length) return;
    _setPushMenuValue("nam_cat_idx", idx);
    _populate_nam_models(idx);
    if (nam_models.length > 0) select_nam_model(0);
}

function select_nam_model(idx) {
    _dbg("nam model", idx, "| now cat", selected_nam_cat, "sel", selected_nam_model);
    idx = parseInt(idx, 10);
    if (isNaN(idx) || idx < 0 || idx >= nam_models.length) return;
    selected_nam_model = idx;
    _setPushMenuValue("Model" + selected_nam_cat, idx);             // mirrors to active per-cat menu
    var m = nam_models[idx];
    outlet(OUT_NAM_LOAD, "load", m.abspath);
    setStatus("Loading model: " + m.name);
    _pushInfo();
    _sendState("set_nam_relpath", m.relpath);
    _updateLiveDrop("nam_live_drop", m.abspath);
    _coverNamDrop();
}

// Push-facing selection: Push encoder dials live.numbox which routes here.
// Clamp the int to the actual range (live.numbox mmax is 99 but folders may
// have fewer items), drive the umenu via `set <idx>`, then call the standard
// selection path. _setPushMenuValue pushes the clamped value back so Push display
// reflects the clamp (otherwise it stays at the over-range value).
function select_nam_cat_by_push(idx) {
    _dbg("nam cat by push", idx, "| now cat", selected_nam_cat, "sel", selected_nam_model);
    idx = parseInt(idx, 10);
    if (isNaN(idx) || nam_categories.length === 0) return;
    if (idx >= nam_categories.length) idx = nam_categories.length - 1;
    if (idx < 0) idx = 0;
    outlet(OUT_NAM_CAT, "set", idx);
    select_nam_category(idx);
}

function select_nam_model_by_push(idx) {
    _dbg("nam model by push", idx, "| now cat", selected_nam_cat, "sel", selected_nam_model);
    idx = parseInt(idx, 10);
    if (isNaN(idx) || nam_models.length === 0) return;
    if (idx >= nam_models.length) idx = nam_models.length - 1;
    if (idx < 0) idx = 0;
    outlet(OUT_NAM_MODEL, "set", idx);
    select_nam_model(idx);
}

// ─── Handlers: IR root + selection ────────────────────────────────────

function _populate_ir_files(idx) {
    idx = parseInt(idx, 10);
    if (isNaN(idx) || idx < 0 || idx >= ir_categories.length) return;
    selected_ir_cat = idx;
    _setPushMenuValue("ir_cat_idx", idx);
    _sendBanksEdit(0, 4, "IR File " + idx);
    var cat = ir_categories[idx];
    var raw = listFilesByExt(cat.abspath, ".wav");
    ir_files = _makeDisplayFiles(raw, /\.(aiff?|wav)$/i, trim_prefix_ir);
    for (var i = 0; i < ir_files.length; i++) {
        ir_files[i].relpath = cat.name + "/" + ir_files[i].origname;
    }
    if (ir_files.length === 0) {
        outlet(OUT_IR, "clear");
        setStatus("No .wav files in " + cat.name);
        return;
    }
    fillMenu(OUT_IR, ir_files, 0);
}

function set_ir_root() {
    var raw = arrayfromargs(arguments).join(" ");
    var p = maxPathToPosix(raw);
    if (!p) { setStatus("error: empty IR root"); return; }
    ir_root = p;
    ir_categories = _buildCategories(p, ".wav");
    _syncPushNames("ir_cat_idx", ir_categories);
    if (ir_categories.length === 0) {
        setStatus("No category subfolders in IR root");
        outlet(OUT_IR_CAT, "clear");
        outlet(OUT_IR, "clear");
        return;
    }
    fillMenu(OUT_IR_CAT, ir_categories, 0);
    selected_ir_cat = 0;
    select_ir_category(0);
}

function select_ir_category(idx) {
    _dbg("ir category", idx, "| now cat", selected_ir_cat, "sel", selected_ir_file);
    idx = parseInt(idx, 10);
    if (isNaN(idx) || idx < 0 || idx >= ir_categories.length) return;
    _setPushMenuValue("ir_cat_idx", idx);
    _populate_ir_files(idx);
    if (ir_files.length > 0) select_ir(0);
}

function select_ir(idx) {
    _dbg("ir file", idx, "| now cat", selected_ir_cat, "sel", selected_ir_file);
    idx = parseInt(idx, 10);
    if (isNaN(idx) || idx < 0 || idx >= ir_files.length) return;
    selected_ir_file = idx;
    _setPushMenuValue("IRFile" + selected_ir_cat, idx);        // mirrors to active per-cat menu
    var f = ir_files[idx];
    outlet(OUT_IR_LOAD, "replace", f.abspath);
    outlet(OUT_IR_NORM, 0.12589);
    setStatus("Loading IR: " + f.name);
    _pushInfo();
    _sendState("set_ir_relpath", f.relpath);
    _updateLiveDrop("ir_live_drop", f.abspath);
    _coverIrDrop();
}

function select_ir_cat_by_push(idx) {
    _dbg("ir cat by push", idx, "| now cat", selected_ir_cat, "sel", selected_ir_file);
    idx = parseInt(idx, 10);
    if (isNaN(idx) || ir_categories.length === 0) return;
    if (idx >= ir_categories.length) idx = ir_categories.length - 1;
    if (idx < 0) idx = 0;
    outlet(OUT_IR_CAT, "set", idx);
    select_ir_category(idx);
}

function select_ir_file_by_push(idx) {
    _dbg("ir file by push", idx, "| now cat", selected_ir_cat, "sel", selected_ir_file);
    idx = parseInt(idx, 10);
    if (isNaN(idx) || ir_files.length === 0) return;
    if (idx >= ir_files.length) idx = ir_files.length - 1;
    if (idx < 0) idx = 0;
    outlet(OUT_IR, "set", idx);
    select_ir(idx);
}

// ─── NAM navigation ───────────────────────────────────────────────────────

function prev_cat() {
    if (nam_categories.length === 0) return;
    var idx = (selected_nam_cat <= 0) ? nam_categories.length - 1 : selected_nam_cat - 1;
    outlet(OUT_NAM_CAT, "set", idx);
    select_nam_category(idx);
}
function next_cat() {
    if (nam_categories.length === 0) return;
    var idx = (selected_nam_cat < 0) ? 0 : (selected_nam_cat + 1) % nam_categories.length;
    outlet(OUT_NAM_CAT, "set", idx);
    select_nam_category(idx);
}
function prev_model() {
    if (nam_models.length === 0) return;
    var idx = (selected_nam_model <= 0) ? nam_models.length - 1 : selected_nam_model - 1;
    outlet(OUT_NAM_MODEL, "set", idx);
    select_nam_model(idx);
}
function next_model() {
    if (nam_models.length === 0) return;
    var idx = (selected_nam_model < 0) ? 0 : (selected_nam_model + 1) % nam_models.length;
    outlet(OUT_NAM_MODEL, "set", idx);
    select_nam_model(idx);
}

// ─── IR navigation ────────────────────────────────────────────────────────
// Uses distinct names (prev_ir_cat etc.) to avoid collision with NAM nav in
// the combined device where both sets route to the same jsloader inlet.

function prev_ir_cat() {
    if (ir_categories.length === 0) return;
    var idx = (selected_ir_cat <= 0) ? ir_categories.length - 1 : selected_ir_cat - 1;
    outlet(OUT_IR_CAT, "set", idx);
    select_ir_category(idx);
}
function next_ir_cat() {
    if (ir_categories.length === 0) return;
    var idx = (selected_ir_cat < 0) ? 0 : (selected_ir_cat + 1) % ir_categories.length;
    outlet(OUT_IR_CAT, "set", idx);
    select_ir_category(idx);
}
function prev_ir() {
    if (ir_files.length === 0) return;
    var idx = (selected_ir_file <= 0) ? ir_files.length - 1 : selected_ir_file - 1;
    outlet(OUT_IR, "set", idx);
    select_ir(idx);
}
function next_ir() {
    if (ir_files.length === 0) return;
    var idx = (selected_ir_file < 0) ? 0 : (selected_ir_file + 1) % ir_files.length;
    outlet(OUT_IR, "set", idx);
    select_ir(idx);
}

// ─── Drag-drop ────────────────────────────────────────────────────────────

function load_dropped_nam() {
    var p = maxPathToPosix(arrayfromargs(arguments).join(" "));
    if (!p || !endsWith(p.toLowerCase(), ".nam")) return;
    if (_updating_live_drop) return;  // programmatic set, not a user drop
    outlet(OUT_NAM_LOAD, "load", p);
    if (_startup_phase) { _startup_nam_abspath = p; return; }
    setStatus("Loaded: " + _showSingleItem(OUT_NAM_MODEL, p, /\.nam$/i));
    _coverNamDrop();
}
function load_dropped_ir() {
    var p = maxPathToPosix(arrayfromargs(arguments).join(" "));
    if (!p) return;
    var pl = p.toLowerCase();
    if (!endsWith(pl, ".wav") && !endsWith(pl, ".aif") && !endsWith(pl, ".aiff")) return;
    outlet(OUT_IR_LOAD, "replace", p);
    outlet(OUT_IR_NORM, 0.12589);
    if (_startup_phase) { _startup_ir_abspath = p; return; }
    setStatus("Loading IR: " + p.slice(p.lastIndexOf("/") + 1));
    _coverIrDrop();
}

function set_trim_prefix_nam(val) {
    trim_prefix_nam = val ? 1 : 0;
    if (selected_nam_cat >= 0 && selected_nam_cat < nam_categories.length) {
        var prevIdx = selected_nam_model;
        _populate_nam_models(selected_nam_cat);
        if (nam_models.length > 0 && prevIdx >= 0 && prevIdx < nam_models.length) {
            outlet(OUT_NAM_MODEL, "set", prevIdx);
            selected_nam_model = prevIdx;
        }
    }
}

function set_trim_prefix_ir(val) {
    trim_prefix_ir = val ? 1 : 0;
    if (selected_ir_cat >= 0 && selected_ir_cat < ir_categories.length) {
        var prevIdx = selected_ir_file;
        _populate_ir_files(selected_ir_cat);
        if (ir_files.length > 0 && prevIdx >= 0 && prevIdx < ir_files.length) {
            outlet(OUT_IR, "set", prevIdx);
            selected_ir_file = prevIdx;
        }
    }
}

// Called when live.thisdevice outlet 1 fires (host sample rate changed).
// Re-read ir_buf so the read-complete chain re-sends "set" to irconv~, which
// resamples the IR to the new host SR. nam~ reloads its model on a host-rate
// change and resamples around it when the rates differ.
function sr_changed() {
    if (selected_ir_file >= 0 && selected_ir_file < ir_files.length) {
        outlet(OUT_IR_LOAD, "replace", ir_files[selected_ir_file].abspath);
    }
}

// ─── Rehydration ──────────────────────────────────────────────────────

// Called by nam_state.js on device load with a JSON string of saved state.
function rehydrate() {
    _startup_phase = false;
    var raw = arrayfromargs(arguments).join(" ");
    if (!raw || !/\S/.test(raw)) return;
    var state;
    try { state = JSON.parse(raw); } catch (e) {
        // Max 8 auto-parses {..} atoms as dict objects; arrayfromargs then
        // returns the dict identifier, not the JSON. Try the raw argument.
        var arg0 = arguments[0];
        if (arg0 && typeof arg0 === "object" && typeof arg0.nam_root !== "undefined") {
            state = arg0;
        } else {
            post("nam_loader: ignoring unparseable state (" + raw.slice(0, 40) + ")\n");
            return;
        }
    }
    _debug = !!state.debug;
    _dbg("rehydrate");
    if (state.nam_root) {
        nam_root = maxPathToPosix(state.nam_root);
        nam_categories = _buildCategories(nam_root, ".nam");
        _syncPushNames("nam_cat_idx", nam_categories);
            if (nam_categories.length > 0) {
            // live.drop fires this device's own saved path before rehydrate
            // runs and load_dropped_nam already loaded it. It wins over
            // state.nam_relpath, which is the last pick of *any* instance.
            var nDropPath = _startup_nam_abspath;
            _startup_nam_abspath = "";
            var nrel = nDropPath ? _abspathToRelpath(nam_categories, nDropPath, ".nam")
                                 : (state.nam_relpath || "");
            var skipLoad = !!nDropPath;
            var nresolved = resolveRelpath(nam_categories, nrel, ".nam");
            var nCatIdx = nresolved.catIdx >= 0 ? nresolved.catIdx : 0;
            var nFileIdx = nresolved.fileIdx >= 0 ? nresolved.fileIdx : 0;
            fillMenu(OUT_NAM_CAT, nam_categories, nCatIdx);
            outlet(OUT_NAM_CAT, "set", nCatIdx);
            _populate_nam_models(nCatIdx);
            if (nam_models.length > 0) {
                outlet(OUT_NAM_MODEL, "set", nFileIdx);
                if (skipLoad) {
                    selected_nam_model = nFileIdx;
                    _setPushMenuValue("Model" + selected_nam_cat, nFileIdx);
                } else {
                    select_nam_model(nFileIdx);
                }
            }
            if (nrel && (nresolved.catIdx < 0 || nresolved.fileIdx < 0)) {
                setStatus("Missing: " + nrel);
            }
            if (nDropPath && !nrel) _showSingleItem(OUT_NAM_MODEL, nDropPath, /\.nam$/i);
        } else {
            fillMenu(OUT_NAM_CAT, nam_categories, 0);
        }
    }
    if (state.ir_root) {
        ir_root = maxPathToPosix(state.ir_root);
        ir_categories = _buildCategories(ir_root, ".wav");
        _syncPushNames("ir_cat_idx", ir_categories);
            if (ir_categories.length > 0) {
            var iDropPath = _startup_ir_abspath;
            _startup_ir_abspath = "";
            var irel = iDropPath ? _abspathToRelpath(ir_categories, iDropPath, ".wav")
                                 : (state.ir_relpath || "");
            var iSkipLoad = !!iDropPath;
            var iresolved = resolveRelpath(ir_categories, irel, ".wav");
            var iCatIdx = iresolved.catIdx >= 0 ? iresolved.catIdx : 0;
            var iFileIdx = iresolved.fileIdx >= 0 ? iresolved.fileIdx : 0;
            fillMenu(OUT_IR_CAT, ir_categories, iCatIdx);
            outlet(OUT_IR_CAT, "set", iCatIdx);
            _populate_ir_files(iCatIdx);
            if (ir_files.length > 0) {
                outlet(OUT_IR, "set", iFileIdx);
                if (iSkipLoad) {
                    selected_ir_file = iFileIdx;
                    _setPushMenuValue("IRFile" + selected_ir_cat, iFileIdx);
                } else {
                    select_ir(iFileIdx);
                }
            }
            if (irel && (iresolved.catIdx < 0 || iresolved.fileIdx < 0)) {
                setStatus("Missing: " + irel);
            }
            if (iDropPath && !irel) _showSingleItem(OUT_IR, iDropPath, /\.(aiff?|wav)$/i);
        } else {
            fillMenu(OUT_IR_CAT, ir_categories, 0);
        }
    }
    _pushInfo();  // covers the skipLoad (live.drop) paths that don't go through select_*
}

function resolveRelpath(cats, relpath, ext) {
    var res = { catIdx: -1, fileIdx: -1 };
    if (!relpath) return res;
    var slash = relpath.indexOf("/");
    if (slash <= 0) return res;
    var catName = relpath.slice(0, slash);
    var fileName = relpath.slice(slash + 1);
    for (var i = 0; i < cats.length; i++) {
        if (cats[i].name === catName) {
            res.catIdx = i;
            var files = listFilesByExt(cats[i].abspath, ext);
            for (var j = 0; j < files.length; j++) {
                if (files[j].name === fileName) { res.fileIdx = j; break; }
            }
            break;
        }
    }
    return res;
}

// ─── Node testability ─────────────────────────────────────────────────
// Exporting under typeof guard lets tests `require()` this file and then
// inject Max globals (outlet, Folder, messnamed, arrayfromargs) before
// invoking the handlers. Per KB §12: tests must not duplicate the SUT.
if (typeof module !== "undefined" && module.exports) {
    module.exports = {
        maxPathToPosix: maxPathToPosix,
        set_nam_root: set_nam_root,
        select_nam_category: select_nam_category,
        select_nam_model: select_nam_model,
        select_nam_cat_by_push: select_nam_cat_by_push,
        select_nam_model_by_push: select_nam_model_by_push,
        set_ir_root: set_ir_root,
        select_ir_category: select_ir_category,
        select_ir: select_ir,
        select_ir_cat_by_push: select_ir_cat_by_push,
        select_ir_file_by_push: select_ir_file_by_push,
        set_trim_prefix_nam: set_trim_prefix_nam,
        set_trim_prefix_ir: set_trim_prefix_ir,
        rehydrate: rehydrate,
        load_dropped_nam: load_dropped_nam,
        load_dropped_ir: load_dropped_ir,
        _internals: {
            setStartupPhaseForTest: function(v) { _startup_phase = v; },
            getNamModels: function() { return nam_models; },
            getIrFiles: function() { return ir_files; },
            populateNamModels: _populate_nam_models,
            populateIrFiles: _populate_ir_files,
            populateBanks: _populateBanks,
            archFromHead: _archFromHead,
            gearTypeFromHead: _gearTypeFromHead,
            hasBakedCab: _hasBakedCab,
            isStereoHead: _isStereoHead,
            getTrimPrefixNam: function() { return trim_prefix_nam; },
            getTrimPrefixIr: function() { return trim_prefix_ir; },
            setPatcherForTest: function(p) { _patcher = p; },
            resetBanksForTest: function() { _banks_created = false; },
        }
    };
}
