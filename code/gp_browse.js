// gp_browse.js - Cex_GenPerf_001
// Browser dei campioni dei sampler (oggetto [v8ui]): si apre al posto del pannello del sampler
// (bottone browse), sfoglia le cartelle, fa sentire il preview e carica il file nel sampler.
//
// Sorgenti: Library (cartelle aggiunte con + folder), Project (data/samples/), Recent (ultimi 20 file caricati).
// Stato in data/browser.json: {roots, recent, last} (riscritto quando cambia).
//
// Clic su un file = selezione e preview (se Auto è acceso) · doppio clic / Load / Invio = carica nel sampler
// Clic su una cartella = selezione · doppio clic / → = apri · ‹ up / ← = sali
// Alt+clic su una cartella della Library (al primo livello) = toglila dalla Library
// Tastiera (messaggi kbd dall'oggetto [key]): ↑ ↓ ← → Invio, lettere = filtro, Backspace, Esc
//
// Inlet: browse <t> | shut | kbd <codice> | addfolder <percorso> | loaded (bang del buffer~ del preview) | done (fine del play~)
// Outlet 0: replace <percorso> verso buffer~ gp_prev
// Outlet 1: start / stop verso play~ gp_prev
// Outlet 2: <t> replace <percorso> verso le voci (route 1..8)
// Outlet 3: bang verso opendialog fold (+ folder)
// Outlet 4: volume del preview (0..1) verso *~

autowatch = 1;
inlets = 1;
outlets = 5;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const PATCHER = this.patcher;
const BOX = this.box;
const PREV = "gp_prev";
const AUDIO = /\.(wav|wave|aif|aiff|flac|mp3|m4a)$/i;
const TEAL = [0.114, 0.62, 0.459];
const ON = [0.95, 0.66, 0.12];
const ROW = 15, TOP = 46, BOT = 52, SBW = 8;
const SRC = ["Library", "Project", "Recent"];
const NREC = 20;

let track = 7, src = 0, path = "", items = [], sel = 0, scroll = 0, filter = "";
let auto = 1, vol = 0.7, playing = false, pendingPlay = false, prevPath = "", prevInfo = "", status = "";
let peaks = [], startedAt = 0;
let state = { roots: [], recent: [], last: "" };
let hot = [];   // zone cliccabili della testata e del fondo: [x, y, w, h, azione]

// ---- percorsi ----
function proj() {
	const f = String(PATCHER.filepath || "").replace(/\\/g, "/");
	return f.replace(/\/[^\/]*$/, "").replace(/\/patchers$/, "");
}
const statePath = () => proj() + "/data/browser.json";
const samplesDir = () => proj() + "/data/samples/";
const base = p => String(p).replace(/[\\\/]+$/, "").split(/[\\\/]/).pop();
const parent = p => String(p).replace(/[\\\/]+$/, "").replace(/[^\\\/]*$/, "");
const withSlash = p => String(p).replace(/[\\\/]*$/, "/");

// ---- stato su disco (JSON in una stringa: i dict di Max trasformano gli array di un elemento) ----
const DICT = new Dict("gp_browser");
// c'è il file? (con Folder: import_json su un file che non c'è scrive un errore in console)
function stateExists() {
	const f = new Folder(proj() + "/data/");
	let found = false;
	f.reset();
	while (!f.end) { if (String(f.filename).toLowerCase() === "browser.json") { found = true; break; } f.next(); }
	f.close();
	return found;
}
function loadState() {
	if (!PATCHER.filepath) return;
	if (!stateExists()) { state = { roots: [], recent: [], last: "" }; return; }
	try {
		DICT.import_json(statePath());
		const s = JSON.parse(String(DICT.get("json")));
		state = { roots: s.roots || [], recent: s.recent || [], last: s.last || "" };
	} catch (e) { state = { roots: [], recent: [], last: "" }; }
}
function saveState() {
	DICT.clear();
	DICT.set("json", JSON.stringify(state));
	DICT.export_json(statePath());
}

// ---- contenuto della cartella / sorgente ----
function listFolder(dir) {
	const d = withSlash(dir), dirs = [], files = [];
	const f = new Folder(d);
	f.reset();
	while (!f.end) {
		const n = f.filename ? String(f.filename) : "";
		if (n && n[0] !== ".") {
			if (f.filetype === "fold") dirs.push({ name: n, path: d + n, dir: true });
			else if (AUDIO.test(n)) files.push({ name: n, path: d + n, dir: false });
		}
		f.next();
	}
	f.close();
	const by = (a, b) => a.name.toLowerCase() < b.name.toLowerCase() ? -1 : 1;
	return dirs.sort(by).concat(files.sort(by));
}
function rawItems() {
	if (src === 1) return listFolder(path || samplesDir());
	if (src === 2) return state.recent.map(p => ({ name: base(p), path: p, dir: false, where: base(parent(p)) }));
	if (!path) return state.roots.map(p => ({ name: base(p), path: p, dir: true, root: true }));
	return listFolder(path);
}
function refresh(keepSel) {
	const f = filter.toLowerCase();
	items = rawItems().filter(it => !f || it.name.toLowerCase().includes(f));
	if (!keepSel) { sel = 0; scroll = 0; }
	sel = Math.max(0, Math.min(sel, items.length - 1));
	visible();
	mgraphics.redraw();
}
// la cartella della Library che contiene path (per il percorso mostrato e per ‹ up)
function rootOf(p) {
	const s = String(p).toLowerCase();
	return state.roots.find(r => s.startsWith(String(r).toLowerCase())) || "";
}
function crumbs() {
	if (src === 2) return "Recent (last " + NREC + " loaded)";
	if (src === 1) return "Project / data / samples" + (path && path !== samplesDir() ? " / " + path.slice(samplesDir().length) : "");
	if (!path) return state.roots.length ? "Library" : "Library: add a folder with + folder";
	const r = rootOf(path);
	return "Library / " + base(r) + (path.length > r.length ? " / " + path.slice(withSlash(r).length).replace(/\/$/, "").replace(/\//g, " / ") : "");
}

// ---- navigazione ----
function enter(it) {
	if (!it || !it.dir) return;
	path = withSlash(it.path);
	filter = "";
	if (src === 0) { state.last = path; saveState(); }
	refresh();
}
function up() {
	if (src === 2) return;
	if (src === 1) { if (path && path !== samplesDir()) { path = parent(path); filter = ""; refresh(); } return; }
	if (!path) return;
	const r = withSlash(rootOf(path));
	const from = base(path);
	path = path.toLowerCase() === r.toLowerCase() ? "" : parent(path);
	filter = "";
	if (src === 0) { state.last = path; saveState(); }
	refresh();
	const i = items.findIndex(it => it.name === from);
	if (i >= 0) { sel = i; visible(); mgraphics.redraw(); }
}
function setSrc(i) {
	src = i;
	filter = "";
	path = src === 0 ? (state.last && rootOf(state.last) ? state.last : "") : src === 1 ? samplesDir() : "";
	refresh();
}
function visible() {
	const n = rows();
	if (sel < scroll) scroll = sel;
	if (sel >= scroll + n) scroll = sel - n + 1;
	scroll = Math.max(0, Math.min(scroll, Math.max(0, items.length - n)));
}
function rows() { return Math.floor((mgraphics.size[1] - TOP - BOT) / ROW); }

// ---- preview ----
const prevTask = new Task(() => {
	const it = items[sel];
	if (!it || it.dir) return;
	if (it.path === prevPath) { if (auto) play(); return; }
	prevPath = it.path;
	pendingPlay = !!auto;
	outlet(1, "stop");
	outlet(0, "replace", it.path);
}, this);
function preview(now) {
	prevTask.cancel();
	if (now) prevTask.execute(); else prevTask.schedule(90);   // scorrendo con le frecce non legge ogni file
}
function play() {
	if (!prevPath) { pendingPlay = true; preview(true); return; }
	outlet(1, "start");   // riparte dall'inizio anche se sta già suonando
	playing = true;
	startedAt = Date.now();
	mgraphics.redraw();
}
function loaded() {
	const b = new Buffer(PREV);
	const N = b.framecount(), ch = b.channelcount(), ms = b.length();
	peaks = [];
	if (N > 0) {
		const x = b.peek(1, 0, N), NP = 200, step = N / NP;
		for (let c = 0; c < NP; c++) {
			let m = 0;
			const a = Math.floor(c * step), e = Math.min(N, Math.floor((c + 1) * step) + 1);
			for (let i = a; i < e; i += Math.max(1, Math.floor((e - a) / 32))) m = Math.max(m, Math.abs(x[i]));
			peaks.push(m);
		}
	}
	prevInfo = N > 0 ? (ms / 1000).toFixed(2) + " s · " + (ch > 1 ? "stereo" : "mono") : "can't read this file";
	if (pendingPlay && N > 0) { pendingPlay = false; play(); }
	mgraphics.redraw();
}
function done() {
	if (Date.now() - startedAt < 40) return;   // bang dello stop che precede un nuovo start
	playing = false;
	mgraphics.redraw();
}
function bang() { loaded(); }

// ---- caricamento nel sampler ----
function loadSel() {
	const it = items[sel];
	if (!it) return;
	if (it.dir) { enter(it); return; }
	outlet(2, track, "replace", it.path);
	state.recent = [it.path].concat(state.recent.filter(p => p !== it.path)).slice(0, NREC);
	saveState();
	status = "Loaded into sampler " + (track === 7 ? "A" : "B") + ": " + it.name;
	if (src === 2) refresh(true);
	mgraphics.redraw();
}

// ---- messaggi ----
// i controlli del pannello del sampler (come in gp_sound.js) vengono nascosti mentre il browser è aperto:
// in presentazione resterebbero disegnati sopra il browser
const SMP = ["label", "mode", "view", "drop", "A", "B", "C", "D", "tune", "rev", "freeze", "rec", "source",
	"slices", "cut", "play", "bars", "browse", "kit", "cdp", "norm"];
function panel(t, show) {
	for (const n of SMP) { const o = PATCHER.getnamed("s" + t + "_" + n); if (o) o.hidden = show ? 0 : 1; }
	// slot FX: la quarta manopola e il sync si vedono solo con gli effetti a tempo (tipo 9 e oltre)
	const ty = PATCHER.getnamed("fx" + t + "_type"), timed = ty && +[].concat(ty.getvalueof())[0] >= 9;
	for (const n of ["label", "type", "a", "b", "mix", "c", "sync", "synclab"]) {
		const o = PATCHER.getnamed("fx" + t + "_" + n), ext = n === "c" || n.startsWith("sync");
		if (o) o.hidden = show && (!ext || timed) ? 0 : 1;
	}
}
function browse(t) {
	track = Math.round(t) === 8 ? 8 : 7;
	loadState();
	status = "";
	const cp = PATCHER.getnamed("smpcdp");   // il pannello CDP sta nello stesso posto
	if (cp) cp.hidden = 1;
	panel(track, false);
	BOX.hidden = 0;
	setSrc(src);
	outlet(4, vol * vol);
}
function shut() {
	prevTask.cancel();
	outlet(1, "stop");
	playing = false;
	BOX.hidden = 1;
	panel(track, true);
}
function addfolder(...p) {
	const d = withSlash(p.join(" "));
	if (!d || d === "/") return;
	loadState();
	if (!state.roots.some(r => r.toLowerCase() === d.toLowerCase())) state.roots.push(d);
	state.last = d;
	saveState();
	src = 0;
	path = d;
	filter = "";
	refresh();
}
function removeRoot(it) {
	state.roots = state.roots.filter(r => r !== it.path);
	saveState();
	refresh(true);
}

// tasti di [key] (codici di Max: 28 ← 29 → 30 ↑ 31 ↓, 13 Invio, 8 Backspace, 27 Esc)
function kbd(k) {
	if (BOX.hidden) return;
	k = Math.round(k);
	if (k === 30 || k === 31) {
		if (!items.length) return;
		sel = Math.max(0, Math.min(items.length - 1, sel + (k === 31 ? 1 : -1)));
		visible();
		status = "";
		mgraphics.redraw();
		if (items[sel] && !items[sel].dir) preview(false);
	} else if (k === 29) enter(items[sel]);
	else if (k === 28) up();
	else if (k === 13) loadSel();
	else if (k === 8) { if (filter) { filter = filter.slice(0, -1); refresh(); } else up(); }
	else if (k === 27) { if (filter) { filter = ""; refresh(); } else shut(); }
	else if (k === 32) { if (playing) { outlet(1, "stop"); playing = false; mgraphics.redraw(); } else play(); }
	else if (k > 32 && k < 127) { filter += String.fromCharCode(k); refresh(); }
}
function anything() { }

// ---- disegno ----
function rgb(c, a) { mgraphics.set_source_rgba(c[0], c[1], c[2], a === undefined ? 1 : a); }
function btn(x, y, w, h, label, on, action, col) {
	const g = mgraphics;
	rgb(on ? (col || ON) : [0.23, 0.23, 0.24]);
	g.rectangle(x, y, w, h);
	g.fill();
	g.set_font_size(11);
	rgb(on ? [0.1, 0.1, 0.1] : [0.82, 0.82, 0.82]);
	const tw = g.text_measure(label)[0];
	g.move_to(x + (w - tw) / 2, y + h / 2 + 4);
	g.show_text(label);
	if (action) hot.push([x, y, w, h, action]);
}
function clipText(s, w) {
	const g = mgraphics;
	if (g.text_measure(s)[0] <= w) return s;
	while (s.length > 1 && g.text_measure(s + "…")[0] > w) s = s.slice(1);
	return "…" + s;
}
function paint() {
	const g = mgraphics, [w, h] = g.size;
	hot = [];
	g.select_font_face("Arial");
	rgb([0.17, 0.17, 0.18]);
	g.rectangle(0, 0, w, h);
	g.fill();
	// testata: traccia, sorgenti, + folder, chiudi
	g.set_font_size(12);
	rgb([1, 1, 1]);
	g.move_to(2, 15);
	g.show_text(track + " sampler " + (track === 7 ? "A" : "B"));
	SRC.forEach((s, i) => btn(86 + i * 62, 2, 58, 18, s, src === i, () => setSrc(i)));
	btn(w - 92, 2, 64, 18, "+ folder", false, () => outlet(3, "bang"));
	btn(w - 24, 2, 22, 18, "✕", false, () => shut());
	// percorso e filtro
	rgb([0.13, 0.13, 0.14]);
	g.rectangle(0, 23, w, 20);
	g.fill();
	btn(2, 24, 40, 18, "‹ up", false, () => up());
	g.set_font_size(11);
	rgb([0.68, 0.68, 0.68]);
	g.move_to(48, 37);
	g.show_text(clipText(crumbs(), w - 170));
	rgb(filter ? ON : [0.3, 0.3, 0.31]);
	g.rectangle(w - 112, 25, 110, 16);
	g.stroke();
	rgb(filter ? [1, 1, 1] : [0.45, 0.45, 0.45]);
	g.move_to(w - 108, 37);
	g.show_text(filter ? clipText(filter, 100) : "type to filter");
	// lista
	const n = rows(), lw = w - SBW - 2;
	rgb([0.135, 0.135, 0.145]);
	g.rectangle(0, TOP, w, n * ROW);
	g.fill();
	if (!items.length) {
		rgb([0.5, 0.5, 0.5]);
		g.move_to(8, TOP + 14);
		g.show_text(filter ? "No files match \"" + filter + "\"" : src === 0 && !path ? "Add a sample folder with + folder" : "No audio files here");
	}
	for (let r = 0; r < n && scroll + r < items.length; r++) {
		const i = scroll + r, it = items[i], y = TOP + r * ROW;
		if (i === sel) { rgb(TEAL); g.rectangle(0, y, lw, ROW); g.fill(); }
		rgb(i === sel ? [0.02, 0.2, 0.17] : it.dir ? [0.95, 0.8, 0.45] : [0.86, 0.86, 0.86]);
		g.move_to(6, y + 11);
		g.show_text((it.dir ? "▸ " : "") + clipText(it.name, lw - (it.where ? 130 : 20)));
		if (it.where) {
			rgb(i === sel ? [0.02, 0.2, 0.17] : [0.5, 0.5, 0.5]);
			const t = clipText(it.where, 110), tw = g.text_measure(t)[0];
			g.move_to(lw - tw - 6, y + 11);
			g.show_text(t);
		}
	}
	// barra di scorrimento
	if (items.length > n) {
		const H = n * ROW, bh = Math.max(12, H * n / items.length), by = TOP + (H - bh) * scroll / (items.length - n);
		rgb([0.3, 0.3, 0.31]);
		g.rectangle(w - SBW, by, SBW, bh);
		g.fill();
	}
	// fondo: forma d'onda del preview, Auto, play, volume, Load
	const fy = h - BOT + 4, ww = 200;
	rgb([0.11, 0.11, 0.115]);
	g.rectangle(0, fy, ww, 34);
	g.fill();
	if (peaks.length) {
		rgb(TEAL);
		const step = ww / peaks.length;
		for (let i = 0; i < peaks.length; i++) {
			const a = Math.min(1, peaks[i]) * 15;
			g.rectangle(i * step, fy + 17 - a, Math.max(1, step - 0.3), Math.max(0.6, a * 2));
		}
		g.fill();
	}
	g.set_font_size(10);
	rgb([0.75, 0.75, 0.75]);
	g.move_to(3, fy + 11);
	g.show_text(prevInfo);
	btn(206, fy + 8, 40, 18, "Auto", !!auto, () => { auto = auto ? 0 : 1; mgraphics.redraw(); }, TEAL);
	btn(250, fy + 8, 26, 18, playing ? "■" : "▶", playing, () => { if (playing) { outlet(1, "stop"); playing = false; mgraphics.redraw(); } else play(); }, TEAL);
	g.set_font_size(10);
	rgb([0.6, 0.6, 0.6]);
	g.move_to(282, fy + 21);
	g.show_text("vol");
	rgb([0.25, 0.25, 0.26]);
	g.rectangle(300, fy + 15, 60, 4);
	g.fill();
	rgb(TEAL);
	g.rectangle(300, fy + 15, 60 * vol, 4);
	g.fill();
	g.rectangle(300 + 60 * vol - 2, fy + 11, 4, 12);
	g.fill();
	btn(w - 64, fy + 6, 62, 22, "Load", true, () => loadSel(), [0.9, 0.9, 0.9]);
	if (status) {
		g.set_font_size(10);
		rgb(ON);
		g.move_to(2, h - 3);
		g.show_text(clipText(status, w - 6));
	}
}

// ---- mouse ----
let dragVol = false, dragSb = false;
function onclick(x, y, but, cmd, shift, caps, alt) {
	const [w, h] = mgraphics.size;
	dragVol = false; dragSb = false;
	for (const [hx, hy, hw, hh, act] of hot)
		if (x >= hx && x < hx + hw && y >= hy && y < hy + hh) { act(); return; }
	const fy = h - BOT + 4;
	if (y >= fy && x >= 296 && x <= 364) { dragVol = true; setVol(x); return; }
	const n = rows();
	if (y >= TOP && y < TOP + n * ROW) {
		if (x >= w - SBW - 2 && items.length > n) { dragSb = true; setScroll(y); return; }
		const i = scroll + Math.floor((y - TOP) / ROW);
		if (i >= items.length) return;
		sel = i;
		status = "";
		const it = items[i];
		if (alt && it.root) { removeRoot(it); return; }
		mgraphics.redraw();
		if (!it.dir) preview(true);
	}
}
function ondblclick(x, y) {
	const n = rows();
	if (y < TOP || y >= TOP + n * ROW) return;
	const i = scroll + Math.floor((y - TOP) / ROW);
	if (i !== sel || i >= items.length) return;
	if (items[i].dir) enter(items[i]); else loadSel();
}
function ondrag(x, y, but) {
	if (!but) { dragVol = false; dragSb = false; return; }
	if (dragVol) setVol(x);
	else if (dragSb) setScroll(y);
}
function setVol(x) {
	vol = Math.max(0, Math.min(1, (x - 300) / 60));
	outlet(4, vol * vol);
	mgraphics.redraw();
}
function setScroll(y) {
	const n = rows();
	scroll = Math.round(Math.max(0, Math.min(1, (y - TOP) / (n * ROW))) * Math.max(0, items.length - n));
	mgraphics.redraw();
}
// rotellina del mouse: scorre la lista (circa 3 righe per scatto: Max dà 0.2 per scatto; scrolly > 0 = verso l'alto)
let wheelAcc = 0;
function onwheel(x, y, scrollx, scrolly) {
	if (!scrolly) return;
	wheelAcc -= scrolly * 15;
	const d = wheelAcc > 0 ? Math.floor(wheelAcc) : Math.ceil(wheelAcc);
	if (!d) return;
	wheelAcc -= d;
	const n = rows();
	scroll = Math.max(0, Math.min(scroll + d, Math.max(0, items.length - n)));
	mgraphics.redraw();
}
function onresize() { mgraphics.redraw(); }
