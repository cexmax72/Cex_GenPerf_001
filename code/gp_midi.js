// gp_midi.js - Cex_GenPerf_001
// MIDI con l'esterno (oggetto [v8]): clock esterno (sync con Ableton Live, Bitwig, Renoise…) e note in uscita.
//
// Clock (menu Clock Int / Ext e porta "in"):
//   Int  il metro della patch fa da clock (la patch chiude il gate del metro in Ext);
//   Ext  il MIDI clock della porta scelta (24 impulsi per quarto) fa avanzare il sequencer:
//        un passo (sedicesimo) ogni 6 impulsi; Start = reset + play, Continue = play, Stop = stop;
//        il BPM viene misurato dagli impulsi e mostrato nel numero BPM.
// Note (porta "MIDI out", interruttore INT / MIDI e menu ch di ogni traccia): note on / off con la durata del gate, velocity
//   dal sequencer (accento 127, altri 89), accordi e arpeggi come le voci interne, mod della traccia
//   come CC 1. INT = suono interno, la traccia non manda nulla; MIDI = motore interno spento.
//   Il canale resta memorizzato quando si torna a INT; sceglierne uno passa a MIDI.
// Riga della traccia: midi<t>_sw (INT / MIDI), midi<t>_ch (canale), cv<t>_btn (CV) che mostra al loro posto
//   i menu cv<t>_pout|gout|mout (una riga aperta alla volta).
// Le scelte (modo, porte, canali) stanno in data/midi.json, riletto all'apertura.
//
// Inlet 0: lista "<t> note|notes|gate|mod …" dall'outlet 0 di gp_engine.js; mode <0|1>; cin <porta…>;
//          nout <porta…>; sw <t> <0|1>; chsel <t> <0..15>; all <0|1>;
//          cvopen <t>; cvout <t> <0..2> <0..16>; play <0|1>; init; panic
// Inlet 1: byte real-time da [rtin] (248 clock, 250 start, 251 continue, 252 stop)
// Outlet 0: port <nome> verso [rtin]
// Outlet 1: byte MIDI e port <nome> verso [midiout]
// Outlet 2: bang / reset verso gp_engine.js (clock esterno)
// Outlet 3: 0 / 1 verso il toggle Play
// Outlet 4: BPM misurato verso il numero BPM
// Outlet 5: <t> active <0|1> verso le voci e gli slot FX (route 1..8): una traccia con un canale MIDI
//           spegne il suo motore interno (risparmio di CPU)
// Outlet 6: midich <t> <canale> verso gp_sound.js (pannello Sound in grigio quando il canale è acceso)

autowatch = 1;
inlets = 2;
outlets = 7;

const PATCHER = this.patcher;
const NT = 8;
const CC_MOD = 1;

// ch = canale in uso (0 = INT, motore interno); chan = canale memorizzato 1..16 (di partenza il numero della traccia)
let cfg = { mode: 0, cin: "", nout: "", ch: [0, 0, 0, 0, 0, 0, 0, 0], chan: [1, 2, 3, 4, 5, 6, 7, 8] };
let ready = false;          // dopo init: prima i menu che si allineano non riscrivono il file

// ---- stato su disco (data/midi.json) ----
const DICT = new Dict("gp_midi");
function proj() {
	const f = String(PATCHER.filepath || "").replace(/\\/g, "/");
	return f.replace(/\/[^\/]*$/, "").replace(/\/patchers$/, "");
}
const cfgPath = () => proj() + "/data/midi.json";
function cfgExists() {
	const f = new Folder(proj() + "/data/");
	let found = false;
	f.reset();
	while (!f.end) { if (String(f.filename).toLowerCase() === "midi.json") { found = true; break; } f.next(); }
	f.close();
	return found;
}
function loadCfg() {
	if (!PATCHER.filepath || !cfgExists()) return;
	try {
		DICT.import_json(cfgPath());
		const s = JSON.parse(String(DICT.get("json")));
		cfg.mode = s.mode ? 1 : 0;
		cfg.cin = String(s.cin || "");
		cfg.nout = String(s.nout || "");
		if (Array.isArray(s.ch)) for (let i = 0; i < NT; i++) cfg.ch[i] = Math.max(0, Math.min(16, Math.round(+s.ch[i] || 0)));
		// file di prima dell'interruttore: senza chan vale il canale in uso, o il numero della traccia
		for (let i = 0; i < NT; i++) {
			const m = Array.isArray(s.chan) ? Math.round(+s.chan[i] || 0) : 0;
			cfg.chan[i] = cfg.ch[i] || (m >= 1 && m <= 16 ? m : i + 1);
		}
	} catch (e) { /* file illeggibile: valori di partenza */ }
}
function saveCfg() {
	if (!ready || !PATCHER.filepath) return;
	DICT.clear();
	DICT.set("json", JSON.stringify(cfg));
	DICT.export_json(cfgPath());
}

// ---- al caricamento: rilegge il file e allinea menu e porte ----
function init() {
	ready = false;
	loadCfg();
	const tab = PATCHER.getnamed("clockmode");
	if (tab) tab.setvalueof(cfg.mode);           // passa dal gate del metro e torna qui come "mode"
	cvRow = 0;
	for (let t = 1; t <= NT; t++) { showRow(t); paintRow(t); paintCv(t); }
	const mi = PATCHER.getnamed("midiclockin"), mo = PATCHER.getnamed("midiout");
	// midiinfo ha appena riempito i due menu con le porte: in cima la voce none (nessuna porta)
	if (mi) { mi.message("insert", 0, "none"); mi.message("setsymbol", cfg.cin || "none"); }
	if (mo) { mo.message("insert", 0, "none"); mo.message("setsymbol", cfg.nout || "none"); }
	outlet(0, "port", cfg.cin || "none");   // rtin di partenza ascolta la prima porta: senza scelta, nessuna
	if (cfg.nout) outlet(1, "port", cfg.nout);
	for (let t = 1; t <= NT; t++) sendActive(t);
	status();
	ready = true;
}

// nome di porta da una lista di parole (l'umenu manda "loopMIDI Port" come due simboli)
const joinName = a => a.map(String).join(" ").trim();

function mode(v) {
	const m = v ? 1 : 0;
	if (m !== cfg.mode) { cfg.mode = m; clocks = -1; saveCfg(); }
}
function cin() {
	const n = joinName(arrayfromargs(arguments));
	cfg.cin = n === "none" ? "" : n;
	outlet(0, "port", cfg.cin || "none");
	saveCfg();
}
function nout() {
	const n = joinName(arrayfromargs(arguments));
	panic();
	cfg.nout = n === "none" ? "" : n;
	if (cfg.nout) outlet(1, "port", cfg.nout);
	for (let t = 1; t <= NT; t++) paintRow(t);
	status();
	saveCfg();
}
// canale in uso della traccia: 0 = INT, 1..16 = MIDI
function setCh(t, c) {
	t = Math.round(t); c = Math.max(0, Math.min(16, Math.round(c)));
	if (t < 1 || t > NT) return;
	if (c !== cfg.ch[t - 1]) { offTrack(t); cfg.ch[t - 1] = c; lastcc[t - 1] = -1; saveCfg(); }
	sendActive(t);
	paintRow(t);
	status();
}
const okT = t => t >= 1 && t <= NT;
// interruttore INT / MIDI della riga
function sw(t, v) {
	t = Math.round(t);
	if (!ready || !okT(t)) return;           // prima di init arrivano i valori iniziali dei controlli
	setCh(t, v ? cfg.chan[t - 1] : 0);
}
// menu del canale (indice 0..15): lo memorizza e passa a MIDI
function chsel(t, i) {
	t = Math.round(t);
	if (!ready || !okT(t)) return;
	cfg.chan[t - 1] = Math.max(1, Math.min(16, Math.round(i) + 1));
	setCh(t, cfg.chan[t - 1]);
}
// tutte le tracce insieme
function all(v) { if (ready) for (let t = 1; t <= NT; t++) setCh(t, v ? cfg.chan[t - 1] : 0); }

// ---- riga della traccia: interruttore, canale, CV ----
const AMBER = [0.95, 0.66, 0.11, 1], BLUE = [0.42, 0.76, 1, 1], RED = [1, 0.6, 0.53, 1];
const DARK = [0.16, 0.17, 0.18, 1], LIGHT = [0.84, 0.85, 0.86, 1], INK = [0.07, 0.07, 0.08, 1];
const SIG = ["pout", "gout", "mout"];
const cvs = new Array(NT).fill(null).map(() => [0, 0, 0]);   // uscite P / G / M di ogni traccia (0 = off)
let cvRow = 0;                               // riga che mostra i menu CV (0 = nessuna)
const obj = n => PATCHER.getnamed(n) || null;
function hide(n, h) { const o = obj(n); if (o) o.hidden = h ? 1 : 0; }

function showRow(t) {
	const cv = cvRow === t;
	hide("midi" + t + "_sw", cv); hide("midi" + t + "_ch", cv);
	for (const s of SIG) hide("cv" + t + "_" + s, !cv);
}
function paintRow(t) {
	const c = cfg.ch[t - 1], s = obj("midi" + t + "_sw"), m = obj("midi" + t + "_ch");
	if (s) {
		s.message("set", c ? 1 : 0);
		s.setattr("activebgoncolor", ...(c ? (cfg.nout ? BLUE : RED) : AMBER));   // rosso = MIDI senza porta
	}
	if (m) m.message("set", cfg.chan[t - 1] - 1);
}
function paintCv(t) {
	const b = obj("cv" + t + "_btn");
	if (!b) return;
	const used = ["P", "G", "M"].filter((s, k) => cvs[t - 1][k] > 0).join("");
	const lit = cvRow === t || used !== "";
	b.setattr("text", cvRow === t ? "close" : "CV " + (used || "off"));
	b.setattr("activebgcolor", ...(lit ? LIGHT : DARK));
	b.setattr("activetextcolor", ...(lit ? INK : LIGHT));
}
function cvopen(t) {
	t = Math.round(t);
	if (!okT(t)) return;
	const old = cvRow;
	cvRow = old === t ? 0 : t;
	if (old && old !== t) { showRow(old); paintCv(old); }
	showRow(t); paintCv(t);
}
function cvout(t, k, n) {
	t = Math.round(t); k = Math.round(k);
	if (!okT(t) || !(k >= 0 && k <= 2)) return;
	cvs[t - 1][k] = Math.round(n);
	paintCv(t);
}
// scritta in alto a destra: quante tracce sono sul MIDI, o l'avviso se manca la porta
function status() {
	const o = obj("midistatus");
	if (!o) return;
	const n = cfg.ch.filter(c => c > 0).length, bad = n > 0 && !cfg.nout;
	const s = n === 1 ? "1 track" : n + " tracks";
	o.message("set", bad ? s + " silent: choose a MIDI out port" : n ? s + " on MIDI, " + (NT - n) + " internal" : "All tracks on internal sound");
	o.setattr("textcolor", ...(bad ? RED : [0.6, 0.6, 0.6, 1]));
}
// motore interno della traccia: spento quando la traccia ha un canale MIDI
function sendActive(t) {
	const c = cfg.ch[t - 1];
	outlet(5, t, "active", c ? 0 : 1);
	outlet(6, "midich", t, c);
}
function play(v) { if (!v) panic(); }

// ---- note in uscita ----
const pend = new Array(NT).fill(null).map(() => []);   // note in attesa del gate
const on = new Array(NT).fill(null).map(() => new Map());   // nota -> [canale, gettone]
const lastcc = new Array(NT).fill(-1);
let token = 0;

function send(status, d1, d2) {
	if (!cfg.nout) return;
	outlet(1, status); outlet(1, d1); outlet(1, d2);
}
function noteOff(t, n) {
	const e = on[t - 1].get(n);
	if (!e) return;
	send(0x80 | (e[0] - 1), n, 0);
	on[t - 1].delete(n);
}
function offTrack(t) { for (const n of Array.from(on[t - 1].keys())) noteOff(t, n); }
function panic() { for (let t = 1; t <= NT; t++) offTrack(t); }

function list() {
	const a = arrayfromargs(arguments);
	const t = Math.round(a[0]), what = a[1];
	if (!(t >= 1 && t <= NT)) return;
	const c = cfg.ch[t - 1];
	if (what === "note") pend[t - 1] = [a[2]];
	else if (what === "notes") pend[t - 1] = a.slice(2);
	else if (what === "gate") {
		const notes = pend[t - 1];
		pend[t - 1] = [];
		if (!c || !cfg.nout) return;
		const vel = Math.max(1, Math.min(127, Math.round((+a[2] || 0) * 127)));
		const dur = Math.max(5, +a[3] || 50);
		for (let n of notes) {
			n = Math.max(0, Math.min(127, Math.round(n)));
			noteOff(t, n);                       // stessa nota ancora accesa: la chiude prima di ribatterla
			const tk = ++token;
			on[t - 1].set(n, [c, tk]);
			send(0x90 | (c - 1), n, vel);
			const task = new Task(() => { const e = on[t - 1].get(n); if (e && e[1] === tk) noteOff(t, n); });
			task.schedule(dur);
		}
	} else if (what === "mod") {
		if (!c || !cfg.nout) return;
		const v = Math.max(0, Math.min(127, Math.round((+a[2] || 0) * 127)));
		if (v !== lastcc[t - 1]) { lastcc[t - 1] = v; send(0xB0 | (c - 1), CC_MOD, v); }
	}
}
function anything() { /* altri messaggi del motore (stepnum, …): ignorati */ }

// ---- clock esterno ----
let clocks = -1;          // impulsi dallo Start (-1 = fermo)
let times = [];           // istanti degli ultimi impulsi, per il BPM
let lastBpm = 0;
const NAVG = 48;         // impulsi su cui si misura il BPM

function msg_int(b) {
	if (inlet !== 1 || cfg.mode !== 1) return;
	if (b === 250) {               // start
		clocks = 0; times = [];
		outlet(2, "reset");
		outlet(3, 1);
	} else if (b === 251) {        // continue
		if (clocks < 0) clocks = 0;
		outlet(3, 1);
	} else if (b === 252) {        // stop
		clocks = -1;
		outlet(3, 0);
	} else if (b === 248) {        // clock
		const now = Date.now();
		// BPM sugli ultimi 48 impulsi (2 quarti); isteresi sul valore non arrotondato, così il numero
		// non salta fra due interi per il jitter degli impulsi (i v8 girano nel thread principale)
		times.push(now);
		if (times.length > NAVG + 1) times.shift();
		if (times.length === NAVG + 1) {
			const raw = 60000 * NAVG / 24 / (times[NAVG] - times[0]);
			if (raw >= 20 && raw <= 300 && Math.abs(raw - lastBpm) > 0.8) { lastBpm = Math.round(raw); outlet(4, lastBpm); }
		}
		if (clocks < 0) return;
		if (clocks % 6 === 0) outlet(2, "bang");
		clocks++;
	}
}
