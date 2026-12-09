// gp_midi.js - Cex_GenPerf_001
// MIDI con l'esterno (oggetto [v8]): clock esterno (sync con Ableton Live, Bitwig, Renoise…) e note in uscita.
//
// Clock (menu Clock Int / Ext e porta "in"):
//   Int  il metro della patch fa da clock (la patch chiude il gate del metro in Ext);
//   Ext  il MIDI clock della porta scelta (24 impulsi per quarto) fa avanzare il sequencer:
//        un passo (sedicesimo) ogni 6 impulsi; Start = reset + play, Continue = play, Stop = stop;
//        il BPM viene misurato dagli impulsi e mostrato nel numero BPM.
// Note (porta "MIDI out" e menu Ch di ogni traccia): note on / off con la durata del gate, velocity
//   dal sequencer (accento 127, altri 89), accordi e arpeggi come le voci interne, mod della traccia
//   come CC 1. Ch off = la traccia non manda nulla.
// Le scelte (modo, porte, canali) stanno in data/midi.json, riletto all'apertura.
//
// Inlet 0: lista "<t> note|notes|gate|mod …" dall'outlet 0 di gp_engine.js; mode <0|1>; cin <porta…>;
//          nout <porta…>; ch <t> <0..16>; play <0|1>; init; panic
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

let cfg = { mode: 0, cin: "", nout: "", ch: [0, 0, 0, 0, 0, 0, 0, 0] };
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
	for (let t = 1; t <= NT; t++) {
		const m = PATCHER.getnamed("midi" + t + "_ch");
		if (m) m.setvalueof(cfg.ch[t - 1]);
	}
	const mi = PATCHER.getnamed("midiclockin"), mo = PATCHER.getnamed("midiout");
	// midiinfo ha appena riempito i due menu con le porte: in cima la voce none (nessuna porta)
	if (mi) { mi.message("insert", 0, "none"); mi.message("setsymbol", cfg.cin || "none"); }
	if (mo) { mo.message("insert", 0, "none"); mo.message("setsymbol", cfg.nout || "none"); }
	outlet(0, "port", cfg.cin || "none");   // rtin di partenza ascolta la prima porta: senza scelta, nessuna
	if (cfg.nout) outlet(1, "port", cfg.nout);
	for (let t = 1; t <= NT; t++) sendActive(t);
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
	saveCfg();
}
function ch(t, c) {
	t = Math.round(t); c = Math.max(0, Math.min(16, Math.round(c)));
	if (t < 1 || t > NT) return;
	if (c !== cfg.ch[t - 1]) { offTrack(t); cfg.ch[t - 1] = c; lastcc[t - 1] = -1; saveCfg(); }
	sendActive(t);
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
