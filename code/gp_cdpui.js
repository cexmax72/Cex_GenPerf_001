// gp_cdpui.js - Cex_GenPerf_001
// Pannello CDP dei sampler (oggetto [v8ui]): si apre al posto del pannello del sampler (bottone cdp),
// sceglie una ricetta di data/cdp_recipes.json, ne regola i parametri e la variante, fa eseguire la ricetta
// (o una catena di ricette) a code/gp_cdp.js ([node.script]) sul campione del sampler, fa sentire originale (A)
// e risultato (B), e il risultato si tiene (Keep: caricato nel sampler) o si scarta (Discard: cancellato).
// Catena: "+" aggiunge la ricetta scelta (con i suoi valori e la variante) come passo; la ricetta selezionata
// è sempre l'ultimo passo. ×8: 8 variazioni in una cartella, Keep la carica come kit.
//
// Inlet: cdp <t> | shut | cdp_recipe ... | cdp_param ... | cdp_recipesdone <n> | cdp_status <testo>
//        cdp_done <wav> <secondi> <durata> | cdp_kit <cartella> <secondi> <n> | cdp_error <testo>
//        bang (buffer~ del preview letto)
// Outlet 0: verso node.script (job: il lavoro in JSON nel Dict gp_cdpjob; recipes; discard <wav o cartella>)
// Outlet 1: verso le voci (route 1..8): <t> writeto <wav> | <t> replace <wav> | <t> kit <cartella>
// Outlet 2: verso gp_engine.js: savestate (per tonica e scala)
// Outlet 3: replace <wav> verso buffer~ gp_cdpprev   Outlet 4: start / stop verso play~ gp_cdpprev

autowatch = 1;
inlets = 1;
outlets = 5;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const PATCHER = this.patcher;
const BOX = this.box;
const PREV = "gp_cdpprev";
const TEAL = [0.114, 0.62, 0.459];
const ON = [0.95, 0.66, 0.12];
const RED = [0.89, 0.29, 0.29];
const GROUPS = ["Spectral", "Waveset", "Rhythm", "Grain", "Scale", "Hybrid", "Space"];
const VARIANTS = ["sober", "unstable", "extreme"];
const ROW = 15, LIST_Y = 46, LIST_W = 150;

let track = 7, recipes = [], group = 0, sel = -1, motion = 0;
let values = {};          // valori delle manopole per ricetta: values[id] = [v0, v1, v2]
let busy = false, status = "", statusCol = [0.7, 0.7, 0.7];
let srcPath = "", srcName = "", result = "", resultInfo = "", ab = 0, peaks = [], playing = false;
let hot = [], drag = null;
let chain = [];           // passi fissati della catena: { r (indice), motion, vals }
let kit = 0, kitSel = 0;  // risultato a kit: numero di file e quello in ascolto
const MAXCHAIN = 5;
const pad2 = n => (n < 10 ? "0" : "") + n;

// ---- percorsi ----
function proj() {
	const f = String(PATCHER.filepath || "").replace(/\\/g, "/");
	return f.replace(/\/[^\/]*$/, "").replace(/\/patchers$/, "");
}
const tmpDir = () => proj() + "/data/cdp_tmp/";

// ---- ricette dal motore ----
function cdp_recipe(i, id, grp, name, desc, pair) {
	if (+i === 0) recipes = [];
	recipes[+i] = { id: String(id), group: String(grp), name: String(name), desc: String(desc), pair: +pair, params: [] };
}
function cdp_param(i, j, key, label, min, max, def, x, isint, tv) {
	const r = recipes[+i];
	if (r) r.params[+j] = { key: String(key), label: String(label), min: +min, max: +max, def: +def, x: +x, int: +isint, tv: +tv };
}
function cdp_recipesdone(n) {
	if (sel < 0 || !inGroup().includes(sel)) { const g = inGroup(); sel = g.length ? g[0] : -1; }
	mgraphics.redraw();
}
const inGroup = () => recipes.map((r, i) => r && r.group === GROUPS[group] ? i : -1).filter(i => i >= 0);
const cur = () => recipes[sel];
// valori della variante m: sober = valori iniziali, extreme = valori "x", unstable = a metà
function variantValues(r, m) {
	return r.params.map(q => {
		const v = m === 0 ? q.def : m === 2 ? q.x : (q.def + q.x) / 2;
		return q.int ? Math.round(v) : v;
	});
}
// una ricetta mai toccata parte dai valori della variante scelta
function vals(r) {
	if (!values[r.id]) values[r.id] = variantValues(r, motion);
	return values[r.id];
}
// variante: cambia i valori della ricetta scelta; le ricette mai toccate li prendono alla prima apertura
function setVariant(m) {
	motion = m;
	const r = cur();
	if (r) values[r.id] = variantValues(r, m);
	mgraphics.redraw();
}

// ---- render ----
function render(count) {
	const r = cur();
	if (!r || busy) return;
	count = count || 1;
	const steps = chain.map(c => ({ r: recipes[c.r], motion: c.motion, vals: c.vals })).concat([{ r, motion, vals: vals(r) }]);
	const pair = steps.some(s => s.r && s.r.pair);
	// campione del sampler (e dell'altro, per gli ibridi) in .wav
	srcPath = tmpDir() + "src_" + track + ".wav";
	outlet(1, track, "writeto", srcPath);
	const nd = new Dict(track + "_gpsmpname");
	srcName = String(nd.get("name") || "sample");
	if (!(+nd.get("frames") > 0)) { setStatus("The sampler is empty", RED); return; }
	let src2 = "-";
	if (pair) {
		const t2 = track === 7 ? 8 : 7;
		src2 = tmpDir() + "src_" + t2 + ".wav";
		outlet(1, t2, "writeto", src2);
		if (!(+new Dict(t2 + "_gpsmpname").get("frames") > 0)) { setStatus("Load a sample in the other sampler first", RED); return; }
	}
	// tempo, tonica e scala del progetto
	const bo = PATCHER.getnamed("bpm");
	let bpm = bo ? +[].concat(bo.getvalueof())[0] : 120;
	if (!(bpm > 0)) bpm = 120;
	outlet(2, "savestate");
	let root = 0, mask = new Array(12).fill(1);
	try {
		const s = JSON.parse(String(new Dict("gp_engstate").get("json")));
		if (s && s.glob) { root = +s.glob.root || 0; if (s.glob.mask && s.glob.mask.length === 12) mask = s.glob.mask; }
	} catch (e) { }
	const base = srcName.replace(/\.[^.]*$/, "").replace(/[^\w\-]+/g, "_").slice(0, 40) || "sample";
	const job = { count, src: srcPath, src2: src2 === "-" ? null : src2, bpm, root, mask: mask.map(Number), base,
		steps: steps.map(s => {
			const params = {};
			s.r.params.forEach((q, j) => { params[q.key] = s.vals[j]; });
			return { recipe: s.r.id, motion: s.motion, params };
		}) };
	new Dict("gp_cdpjob").set("json", JSON.stringify(job));
	busy = true;
	setStatus("starting...", [0.7, 0.7, 0.7]);
	outlet(0, "job");
}
// catena: aggiunge la ricetta scelta come passo fisso (la selezione resta l'ultimo passo)
function chainAdd() {
	const r = cur();
	if (!r || chain.length >= MAXCHAIN) return;
	chain.push({ r: sel, motion, vals: vals(r).slice() });
	mgraphics.redraw();
}
function setStatus(s, col) { status = s; statusCol = col || [0.7, 0.7, 0.7]; mgraphics.redraw(); }
function cdp_status(...s) { setStatus(s.join(" "), [0.7, 0.7, 0.7]); }
function cdp_error(...s) {
	busy = false;
	post("gp_cdpui: " + s.join(" ") + "\n");
	setStatus(s.join(" "), RED);
}
function cdp_done(file, secs, dur) {
	busy = false;
	kit = 0;
	result = String(file);
	resultInfo = (+dur).toFixed(2) + " s";
	setStatus("Done in " + (+secs).toFixed(1) + " s: " + result.split("/").pop(), TEAL);
	listen(1);
}
function cdp_kit(dir, secs, n) {
	busy = false;
	result = String(dir);
	kit = Math.round(n) || 0;
	kitSel = 0;
	resultInfo = kit + " files";
	setStatus("Kit of " + kit + " in " + (+secs).toFixed(1) + " s: " + result.split("/").pop(), TEAL);
	listen(1);
}
const resultFile = () => kit ? result + "/" + pad2(kitSel + 1) + ".wav" : result;

// ---- ascolto A / B ----
function listen(which) {
	ab = which;
	const f = which ? (result ? resultFile() : "") : srcPath;
	if (!f) { mgraphics.redraw(); return; }
	outlet(4, "stop");
	outlet(3, "replace", f);   // a lettura finita arriva un bang: forma d'onda e play
}
function bang() {
	const b = new Buffer(PREV);
	const N = b.framecount();
	peaks = [];
	if (N > 0) {
		const x = b.peek(1, 0, N), NP = 180, st = N / NP;
		for (let c = 0; c < NP; c++) {
			let m = 0;
			const a = Math.floor(c * st), e = Math.min(N, Math.floor((c + 1) * st) + 1);
			for (let i = a; i < e; i += Math.max(1, Math.floor((e - a) / 32))) m = Math.max(m, Math.abs(x[i]));
			peaks.push(m);
		}
		outlet(4, "start");
		playing = true;
	}
	mgraphics.redraw();
}
function keep() {
	if (!result) return;
	outlet(4, "stop");
	if (kit) outlet(1, track, "kit", result);   // il sampler passa alla modalità kit
	else outlet(1, track, "replace", result);
	setStatus((kit ? "Kit loaded into sampler " : "Loaded into sampler ") + (track === 7 ? "A" : "B") + ": " + result.split("/").pop(), TEAL);
	result = ""; resultInfo = ""; kit = 0;
}
function discard() {
	if (!result) return;
	outlet(4, "stop");
	outlet(0, "discard", result);
	setStatus("Discarded " + result.split("/").pop(), [0.7, 0.7, 0.7]);
	result = ""; resultInfo = ""; peaks = []; kit = 0;
}

// ---- apertura e chiusura (i controlli del pannello del sampler vengono nascosti: vedi gp_browse.js) ----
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
function cdp(t) {
	track = Math.round(t) === 8 ? 8 : 7;
	const br = PATCHER.getnamed("smpbrowser");
	if (br) br.hidden = 1;
	panel(track, false);
	BOX.hidden = 0;
	if (!recipes.length) outlet(0, "recipes");
	status = busy ? status : "";
	mgraphics.redraw();
}
function shut() {
	outlet(4, "stop");
	playing = false;
	BOX.hidden = 1;
	panel(track, true);
}
function anything() { }

// ---- disegno ----
function rgb(c, a) { mgraphics.set_source_rgba(c[0], c[1], c[2], a === undefined ? 1 : a); }
function btn(x, y, w, h, label, on, action, col, fs) {
	const g = mgraphics;
	rgb(on ? (col || ON) : [0.23, 0.23, 0.24]);
	g.rectangle(x, y, w, h);
	g.fill();
	g.set_font_size(fs || 11);
	rgb(on ? [0.1, 0.1, 0.1] : [0.82, 0.82, 0.82]);
	const tw = g.text_measure(label)[0];
	g.move_to(x + (w - tw) / 2, y + h / 2 + 4);
	g.show_text(label);
	if (action) hot.push([x, y, w, h, action]);
}
function clip(s, w) {
	const g = mgraphics;
	if (g.text_measure(s)[0] <= w) return s;
	while (s.length > 1 && g.text_measure(s + "…")[0] > w) s = s.slice(0, -1);
	return s + "…";
}
function wrap(s, w, maxLines) {
	const g = mgraphics, words = String(s).split(" "), lines = [];
	let line = "";
	for (const wd of words) {
		const t = line ? line + " " + wd : wd;
		if (g.text_measure(t)[0] > w && line) { lines.push(line); line = wd; } else line = t;
	}
	if (line) lines.push(line);
	if (lines.length > maxLines) { lines.length = maxLines; lines[maxLines - 1] = clip(lines[maxLines - 1] + "…", w); }
	return lines;
}
function fmtv(q, v) {
	if (q.int) return String(Math.round(v));
	const a = Math.abs(v);
	return a >= 100 ? v.toFixed(0) : a >= 10 ? v.toFixed(1) : a >= 1 ? v.toFixed(2) : v.toFixed(3);
}
function paint() {
	const g = mgraphics, [w, h] = g.size;
	hot = [];
	g.select_font_face("Arial");
	rgb([0.17, 0.17, 0.18]);
	g.rectangle(0, 0, w, h);
	g.fill();
	// testata
	g.set_font_size(12);
	rgb([1, 1, 1]);
	g.move_to(2, 15);
	g.show_text(track + " sampler " + (track === 7 ? "A" : "B") + " · CDP");
	btn(w - 24, 2, 22, 18, "✕", false, () => shut());
	// gruppi
	const gw = (w - 2) / GROUPS.length;
	GROUPS.forEach((gn, i) => btn(i * gw, 23, gw - 2, 18, gn, group === i, () => {
		group = i;
		const l = inGroup();
		if (!l.includes(sel)) sel = l.length ? l[0] : -1;
		mgraphics.redraw();
	}, null, 10));
	// lista delle ricette del gruppo
	rgb([0.135, 0.135, 0.145]);
	g.rectangle(0, LIST_Y, LIST_W, h - LIST_Y - 44);
	g.fill();
	g.set_font_size(11);
	if (!recipes.length) {
		rgb([0.5, 0.5, 0.5]);
		g.move_to(6, LIST_Y + 12);
		g.show_text("Loading recipes...");
	}
	inGroup().forEach((i, k) => {
		const y = LIST_Y + k * ROW, r = recipes[i];
		if (i === sel) { rgb(TEAL); g.rectangle(0, y, LIST_W, ROW); g.fill(); }
		rgb(i === sel ? [0.02, 0.2, 0.17] : [0.86, 0.86, 0.86]);
		g.move_to(6, y + 11);
		g.show_text(clip(r.name, LIST_W - 10));
		hot.push([0, y, LIST_W, ROW, () => { sel = i; mgraphics.redraw(); }]);
	});
	// dettagli della ricetta
	const r = cur(), X = LIST_W + 8, RW = w - X - 2;
	if (r) {
		g.set_font_size(10);
		rgb([0.68, 0.68, 0.68]);
		wrap(r.desc + (r.pair ? " (uses the other sampler)" : ""), RW, 2).forEach((l, i) => { g.move_to(X, LIST_Y + 10 + i * 12); g.show_text(l); });
		// manopole
		const v = vals(r), kw = RW / 3;
		r.params.forEach((q, j) => {
			const cx = X + kw * j + kw / 2, cy = LIST_Y + 47, rad = 14;
			const t = (v[j] - q.min) / (q.max - q.min);
			g.set_line_width(3);
			rgb([0.3, 0.3, 0.31]);
			g.arc(cx, cy, rad, Math.PI * 0.75, Math.PI * 2.25);
			g.stroke();
			rgb(q.tv && motion ? ON : TEAL);
			g.arc(cx, cy, rad, Math.PI * 0.75, Math.PI * (0.75 + 1.5 * Math.max(0.001, t)));
			g.stroke();
			g.set_font_size(10);
			rgb([0.9, 0.9, 0.9]);
			const vs = fmtv(q, v[j]), vw = g.text_measure(vs)[0];
			g.move_to(cx - vw / 2, cy + 4);
			g.show_text(vs);
			rgb([0.65, 0.65, 0.65]);
			const ls = clip(q.label, kw - 4), lw = g.text_measure(ls)[0];
			g.move_to(cx - lw / 2, cy + rad + 13);
			g.show_text(ls);
			hot.push([cx - kw / 2, cy - rad - 4, kw, rad * 2 + 20, () => { drag = { j, y: 0, v: v[j] }; }, "knob"]);
		});
		// varianti
		const vw3 = (RW - 8) / 3;
		VARIANTS.forEach((n, i) => btn(X + i * (vw3 + 4), LIST_Y + 80, vw3, 16, n, motion === i, () => setVariant(i), i ? ON : TEAL));
		// render: una copia o 8 variazioni (kit)
		btn(X, LIST_Y + 100, 58, 20, busy ? "Running" : "Render", !busy, () => render(1), [0.9, 0.9, 0.9]);
		btn(X + 62, LIST_Y + 100, 30, 20, "×8", !busy, () => render(8), [0.9, 0.9, 0.9]);
		g.set_font_size(10);
		rgb(statusCol);
		wrap(status, RW - 98, 2).forEach((l, i) => { g.move_to(X + 98, LIST_Y + 108 + i * 12); g.show_text(l); });
		// catena: + aggiunge la ricetta scelta; clic su un passo lo toglie; l'ultimo (attenuato) è la ricetta scelta
		const cy2 = LIST_Y + 126;
		btn(X, cy2, 20, 16, "+", false, () => chainAdd(), null, 12);
		let cx2 = X + 24;
		const items = chain.map((c, k) => ({ name: recipes[c.r] ? recipes[c.r].name : "?", m: c.motion, k })).concat([{ name: r.name, m: motion, k: -1 }]);
		const cw = Math.min(70, (RW - 24 - 24 - (items.length - 1) * 8) / items.length);
		g.set_font_size(9);
		items.forEach((it, i) => {
			if (i) { rgb([0.55, 0.55, 0.55]); g.move_to(cx2 - 7, cy2 + 12); g.show_text("›"); }
			rgb(it.k < 0 ? [0.2, 0.2, 0.21] : it.m ? [0.42, 0.3, 0.1] : [0.08, 0.33, 0.25]);
			g.rectangle(cx2, cy2, cw, 16);
			g.fill();
			rgb(it.k < 0 ? [0.6, 0.6, 0.6] : [0.92, 0.92, 0.92]);
			g.move_to(cx2 + 3, cy2 + 11);
			g.show_text(clip(it.name, cw - 6));
			if (it.k >= 0) hot.push([cx2, cy2, cw, 16, () => { chain.splice(it.k, 1); mgraphics.redraw(); }]);
			cx2 += cw + 8;
		});
		if (chain.length) btn(X + RW - 20, cy2, 20, 16, "✕", false, () => { chain = []; mgraphics.redraw(); }, null, 10);
	}
	// fondo: forma d'onda, A / B, Keep, Discard
	const fy = h - 40, ww = 180;
	rgb([0.11, 0.11, 0.115]);
	g.rectangle(0, fy + 2, ww, 34);
	g.fill();
	if (peaks.length) {
		rgb(ab ? ON : TEAL);
		const st = ww / peaks.length;
		for (let i = 0; i < peaks.length; i++) {
			const a = Math.min(1, peaks[i]) * 15;
			g.rectangle(i * st, fy + 19 - a, Math.max(1, st - 0.3), Math.max(0.6, a * 2));
		}
		g.fill();
	}
	g.set_font_size(10);
	rgb([0.75, 0.75, 0.75]);
	if (kit && ab) {
		// kit: un riquadro per file, clic = ascolta quello
		const kw2 = ww / kit;
		for (let i = 0; i < kit; i++) {
			rgb(i === kitSel ? ON : [0.25, 0.25, 0.26], i === kitSel ? 0.9 : 0.8);
			g.rectangle(i * kw2 + 1, fy + 3, kw2 - 2, 11);
			g.fill();
			rgb(i === kitSel ? [0.1, 0.1, 0.1] : [0.85, 0.85, 0.85]);
			g.set_font_size(9);
			g.move_to(i * kw2 + kw2 / 2 - 3, fy + 12);
			g.show_text(String(i + 1));
			hot.push([i * kw2, fy + 2, kw2, 34, () => { kitSel = i; listen(1); }]);
		}
	} else {
		g.move_to(3, fy + 13);
		g.show_text(ab ? "B result " + resultInfo : srcPath ? "A original" : "");
	}
	btn(ww + 6, fy + 9, 34, 20, "A", ab === 0 && !!srcPath, () => listen(0), TEAL);
	btn(ww + 44, fy + 9, 34, 20, "B", ab === 1 && !!result, () => listen(1), ON);
	btn(w - 140, fy + 9, 66, 20, "Discard", false, () => discard());
	btn(w - 70, fy + 9, 68, 20, "Keep", !!result, () => keep(), TEAL);
}

// ---- mouse ----
function onclick(x, y) {
	drag = null;
	for (const hz of hot) {
		const [hx, hy, hw, hh, act, kind] = hz;
		if (x >= hx && x < hx + hw && y >= hy && y < hy + hh) {
			act();
			if (kind === "knob" && drag) drag.y = y;
			return;
		}
	}
}
function ondblclick(x, y) {
	// doppio clic su una manopola: torna al valore della variante
	for (const [hx, hy, hw, hh, , kind] of hot)
		if (kind === "knob" && x >= hx && x < hx + hw && y >= hy && y < hy + hh) { setVariant(motion); return; }
	// doppio clic su una ricetta: render
	if (x < LIST_W && y >= LIST_Y) render();
}
function ondrag(x, y, but) {
	if (!but) { drag = null; return; }
	const r = cur();
	if (!drag || !r) return;
	const q = r.params[drag.j], v = vals(r);
	let t = (drag.v - q.min) / (q.max - q.min) + (drag.y - y) / 150;
	t = Math.max(0, Math.min(1, t));
	let nv = q.min + t * (q.max - q.min);
	if (q.int) nv = Math.round(nv);
	v[drag.j] = nv;
	mgraphics.redraw();
}
function onresize() { mgraphics.redraw(); }
