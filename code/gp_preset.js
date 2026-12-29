// gp_preset.js - Cex_GenPerf_001
// Preset (oggetto [v8ui]): 16 slot che salvano e richiamano tutto lo stato della performance:
//   - sequencer (gp_engine.js): parametri delle 8 tracce, matrice di modulazione, registro Turing
//     (le note della melodia), tonica, scala e note accese;
//   - suono: motore e manopole di ogni motore delle tracce 1-6 (pannello Sound), volumi, BPM;
//   - sampler 7-8: modalità, manopole A-D di ogni modalità, tune, rev, freeze, sorgente, fette, taglio,
//     battute, e il campione, copiato nella cartella dei campioni del progetto (data/samples/): il file
//     originale se il buffer arriva da un file non modificato, altrimenti (kit, registrazione, normalize) il buffer in un .wav.
// Restano fuori le impostazioni del setup: master, uscite CV, Roto-Control, Launchpad.
//
// Banco: data/presets/gp_presets.json (riscritto a ogni store / clear), campioni in data/samples/ (il preset ne tiene il nome).
// I banchi salvati prima usano ancora data/presets/p<NN>_t<7|8>.wav, finché lo slot non viene salvato di nuovo.
// Scambio con gli altri script attraverso i dict (stringa JSON nella chiave "json"):
//   gp_engstate          gp_engine.js: savestate / loadstate
//   <t>_gpsmpstate       gp_smp.js della traccia t: savestate <cartella campioni> / loadstate <cartella campioni> <wav vecchio>
//
// Clic: New due volte entro 2 s = si riparte da capo · slot pieno = recall · Store e poi uno slot (oppure shift+clic) = store
// · alt+clic = cancella lo slot.
// Messaggi: store <n> | recall <n> | clear <n> | load (rilegge il banco dal disco) | New / newproject (si riparte da capo)
// Outlet 0: savestate / loadstate verso gp_engine.js
// Outlet 1: <t> savestate|loadstate ... verso le voci (route 1..8 dopo il motore)

autowatch = 1;
inlets = 1;
outlets = 2;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const NSLOT = 16, NEW_W = 40, STORE_W = 46, SLOT_X = NEW_W + 3 + STORE_W + 4;
const ON = [0.95, 0.66, 0.12];          // giallo dei tab attivi
const RED = [0.89, 0.29, 0.29];
const SMP_TRACKS = [7, 8];
const SMP_UI = ["mode", "tune", "rev", "freeze", "source", "slices", "cut", "bars", "play"];   // mode per primo
const PATCHER = this.patcher;

let bank = { version: 1, slots: {} };
let current = 0, armed = false, sure = false;
// New chiede conferma: il primo clic mostra "Sure?" per 2 s, il secondo riparte da capo
const sureTask = new Task(() => { sure = false; mgraphics.redraw(); });

// ---- percorsi: <progetto>/data/presets e <progetto>/data/samples ----
function proj() {
	const f = String(PATCHER.filepath || "").replace(/\\/g, "/");
	return f.replace(/\/[^\/]*$/, "").replace(/\/patchers$/, "");
}
const dir = () => proj() + "/data/presets/";
const samplesDir = () => proj() + "/data/samples/";
const bankPath = () => dir() + "gp_presets.json";
const wavPath = (n, t) => dir() + "p" + (n < 10 ? "0" : "") + n + "_t" + t + ".wav";

// ---- controlli della patch per nome ----
function ctl(name) { return PATCHER.getnamed(name) || null; }
function val(o) {
	const v = o.getvalueof();
	return +(Array.isArray(v) ? v[0] : v);
}
function uiNames() {
	const n = ["bpm"];
	for (let t = 1; t <= 8; t++) n.push("vol" + t);
	for (let t = 1; t <= 8; t++) for (const k of ["type", "a", "b", "mix", "c", "sync"]) n.push("fx" + t + "_" + k);   // slot FX
	for (let t = 1; t <= 6; t++) {
		n.push("snd" + t + "_engine");
		for (let e = 0; e < 5; e++)
			for (let k = 1; k <= 14; k++) {
				const nm = "snd" + t + "_" + e + "_" + k;
				if (!ctl(nm)) break;
				n.push(nm);
			}
	}
	return n;
}

// ---- dict di scambio (riferimenti fissi: un dict senza riferimenti può sparire) ----
const DICTS = {};
const dict = name => DICTS[name] || (DICTS[name] = new Dict(name));
function getJSON(name) {
	const s = dict(name).get("json");
	return s ? JSON.parse(String(s)) : null;
}
function putJSON(name, obj) { dict(name).set("json", JSON.stringify(obj)); }

// ---- banco su disco ----
function load() {
	if (!PATCHER.filepath) return;   // patcher non ancora salvato o in caricamento: ci pensa loadbang
	const d = dict("gp_presets");
	try {
		d.import_json(bankPath());
		const b = JSON.parse(d.stringify());
		bank = { version: 1, slots: (b && b.slots) || {} };
	} catch (e) {
		post("gp_preset: no bank in " + bankPath() + ", starting empty\n");
		bank = { version: 1, slots: {} };
	}
	mgraphics.redraw();
}
function saveBank() {
	const d = dict("gp_presets");
	d.parse(JSON.stringify(bank));
	d.export_json(bankPath());
}

// data e ora locali, AAAA-MM-GG hh:mm
function stamp() {
	const d = new Date(), z = v => (v < 10 ? "0" : "") + v;
	return d.getFullYear() + "-" + z(d.getMonth() + 1) + "-" + z(d.getDate()) + " " + z(d.getHours()) + ":" + z(d.getMinutes());
}

// ---- store / recall ----
function store(n) {
	n = Math.round(n);
	if (n < 1 || n > NSLOT) return;
	load();   // rilegge il banco: se un altro preset è stato salvato nel frattempo (anche da un'altra copia della patch) non va perso
	outlet(0, "savestate");
	const smp = {};
	for (const t of SMP_TRACKS) {
		outlet(1, t, "savestate", samplesDir());
		const s = getJSON(t + "_gpsmpstate");
		if (!s) continue;
		const ui = {};
		for (const k of SMP_UI) { const o = ctl("s" + t + "_" + k); if (o) ui[k] = val(o); }
		s.ui = ui;
		smp[t] = s;
	}
	const ui = {};
	for (const nm of uiNames()) { const o = ctl(nm); if (o) ui[nm] = val(o); }
	bank.slots[n] = { saved: stamp(),
		engine: getJSON("gp_engstate"), ui, smp };
	saveBank();
	current = n; armed = false;
	mgraphics.redraw();
}

function recall(n) {
	n = Math.round(n);
	const pr = bank.slots[n];
	if (!pr) return;
	const ui = pr.ui || {};
	// motori prima delle manopole (il cambio di motore aggiorna menu e matrice)
	const names = Object.keys(ui).sort((a, b) => (/_engine$/.test(b) ? 1 : 0) - (/_engine$/.test(a) ? 1 : 0));
	for (const nm of names) { const o = ctl(nm); if (o) o.setvalueof(ui[nm]); }
	// sampler: stato e buffer, poi la modalità (che rimanda le manopole al pannello) e gli altri controlli
	for (const t of SMP_TRACKS) {
		const s = pr.smp && pr.smp[t];
		if (!s) continue;
		putJSON(t + "_gpsmpstate", s);
		outlet(1, t, "loadstate", samplesDir(), wavPath(n, t));
		for (const k of SMP_UI) {
			const o = ctl("s" + t + "_" + k);
			if (o && s.ui && s.ui[k] !== undefined) o.setvalueof(s.ui[k]);
		}
	}
	// sequencer per ultimo: le destinazioni della matrice dipendono dal motore appena scelto
	if (pr.engine) { putJSON("gp_engstate", pr.engine); outlet(0, "loadstate"); }
	current = n; armed = false;
	mgraphics.redraw();
}

// ---- New: si riparte da capo, come all'apertura della patch (il banco dei preset non si tocca) ----
// controlli: il loro valore iniziale (_parameter_initial), altrimenti NEW_FALLBACK o 0; motori prima delle manopole
const NEW_FALLBACK = { bpm: 120 };
function initialOf(nm, o) {
	try {
		if (+[].concat(o.getattr("_parameter_initial_enable"))[0]) {
			const v = [].concat(o.getattr("_parameter_initial"))[0];
			if (v !== undefined && v !== null && isFinite(+v)) return +v;
		}
	} catch (e) { }
	return NEW_FALLBACK[nm] !== undefined ? NEW_FALLBACK[nm] : 0;
}
function newproject() {
	for (const t of SMP_TRACKS) outlet(1, t, "newstate");
	const names = uiNames().sort((a, b) => (/_engine$/.test(b) ? 1 : 0) - (/_engine$/.test(a) ? 1 : 0));
	for (const t of SMP_TRACKS) for (const k of SMP_UI) names.push("s" + t + "_" + k);
	for (const nm of names) { const o = ctl(nm); if (o) o.setvalueof(initialOf(nm, o)); }
	outlet(0, "newstate");
	current = 0; armed = false;
	mgraphics.redraw();
}
function New() { newproject(); }   // messaggio New (senza conferma)
function newClick() {
	if (sure) { sure = false; sureTask.cancel(); newproject(); return; }
	sure = true; armed = false;
	sureTask.schedule(2000);
	mgraphics.redraw();
}

function clear(n) {
	n = Math.round(n);
	load();
	if (!bank.slots[n]) return;
	delete bank.slots[n];
	saveBank();
	if (current === n) current = 0;
	mgraphics.redraw();
}

// ---- disegno ----
function geom() {
	const [w, h] = mgraphics.size;
	return { w, h, cw: (w - SLOT_X) / NSLOT };
}
function paint() {
	const g = mgraphics;
	const { w, h, cw } = geom();
	g.set_source_rgba(0.13, 0.13, 0.14, 1);
	g.rectangle(0, 0, w, h);
	g.fill();
	g.select_font_face("Arial");
	// pulsanti New e Store
	const button = (x, bw, label, on, txt) => {
		g.set_source_rgba(...(on ? RED : [0.3, 0.3, 0.32]), 1);
		g.rectangle(x, 0, bw, h);
		g.fill();
		g.set_font_size(11);
		g.set_source_rgba(...(on ? [1, 1, 1] : txt), 1);
		const tw = g.text_measure(label)[0];
		g.move_to(x + (bw - tw) / 2, h / 2 + 4);
		g.show_text(label);
	};
	button(0, NEW_W, sure ? "Sure?" : "New", sure, [0.94, 0.6, 0.48]);
	button(NEW_W + 3, STORE_W, "Store", armed, [0.85, 0.85, 0.85]);
	// slot
	for (let i = 0; i < NSLOT; i++) {
		const n = i + 1, x = SLOT_X + i * cw;
		const full = !!bank.slots[n];
		if (n === current && full) g.set_source_rgba(...ON, 1);
		else if (full) g.set_source_rgba(0.45, 0.45, 0.48, 1);
		else g.set_source_rgba(0.22, 0.22, 0.24, 1);
		g.rectangle(x + 1, 0, cw - 2, h);
		g.fill();
		if (armed) {
			g.set_source_rgba(...RED, 1);
			g.set_line_width(1.5);
			g.rectangle(x + 1.75, 0.75, cw - 3.5, h - 1.5);
			g.stroke();
		}
		g.set_font_size(10);
		if (n === current && full) g.set_source_rgba(0.1, 0.1, 0.1, 1);
		else g.set_source_rgba(full ? 0.95 : 0.5, full ? 0.95 : 0.5, full ? 0.95 : 0.5, 1);
		const s = String(n), sw = g.text_measure(s)[0];
		g.move_to(x + (cw - sw) / 2, h / 2 + 4);
		g.show_text(s);
	}
}

function onclick(x, y, but, cmd, shift, caps, alt) {
	const { cw } = geom();
	if (x < NEW_W) { newClick(); return; }
	if (sure) { sure = false; sureTask.cancel(); }
	if (x < SLOT_X - 4) { armed = !armed; mgraphics.redraw(); return; }
	const n = Math.floor((x - SLOT_X) / cw) + 1;
	if (n < 1 || n > NSLOT) return;
	if (alt) clear(n);
	else if (armed || shift) store(n);
	else recall(n);
}

function onresize() { mgraphics.redraw(); }
function loadbang() { load(); }
load();
