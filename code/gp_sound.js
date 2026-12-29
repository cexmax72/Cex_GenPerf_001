// gp_sound.js - Cex_GenPerf_001
// Modulo Sound (oggetto [v8]): mostra il menu Engine e le manopole del motore della traccia selezionata,
// oppure il pannello del sampler se è selezionata la traccia 7 o 8.
// Tutti i controlli del modulo sono sovrapposti nella patch e si chiamano
//   snd<t>_engine          menu del motore della traccia t (1-6)
//   snd<t>_<e>_<k>         manopola k (1..14) del motore e della traccia t
//   s<t>_<nome>            controlli del pannello del sampler t (7-8), nomi in SMP
// Questo script li trova per nome e li mostra o nasconde (attributo hidden).
//
// Inlet 0: messaggi dell'outlet 1 di gp_engine.js (usa solo "sel <t>"),
//          midich <t> <canale> da gp_midi.js (canale > 0 = motore interno spento: pannello in grigio),
//          engsel <t> <e> dal menu Engine, fxsel <t> dai menu tipo e sync dello slot FX, init (al caricamento)
// Outlet 0: eng <t> <e> e fxlabels <t> <a> <b> <c> verso gp_engine.js (destinazioni della matrice)
// Outlet 1: <t> engine <e> verso le voci (al caricamento, per allinearle ai menu)

autowatch = 1;
inlets = 1;
outlets = 2;

const NSND = 6;          // tracce con il pannello Sound
const MAXK = 14;
const PATCHER = this.patcher;
// controlli del pannello del sampler (varname s<t>_<nome>, vedi samplerPanel() in genera_patch.js)
const SMP = ["label", "mode", "view", "drop", "A", "B", "C", "D", "tune", "rev", "freeze", "rec", "source",
	"slices", "cut", "play", "bars", "browse", "kit", "cdp", "norm"];
const smpNames = t => SMP.map(n => "s" + t + "_" + n);
// slot FX di ogni traccia (fxSlot() in genera_patch.js), in fondo al modulo
const FX = ["label", "type", "a", "b", "mix"];
const FXT = ["c", "sync", "synclab"];          // solo per gli effetti a tempo: delay, reverb, comb+, comb-
const FX_TIMED = 9;                            // primo tipo a tempo nel menu
const FX_LABELS = { 9: ["Time", "Feedbk", "Damp"], 10: ["Decay", "Size", "Damp"], 11: ["Freq", "Feedbk", "Sweep"], 12: ["Freq", "Feedbk", "Sweep"] };
const fxAll = t => FX.concat(FXT).map(n => "fx" + t + "_" + n);
function menuVal(name) { const m = obj(name); return m ? Math.round(+[].concat(m.getvalueof())[0]) || 0 : 0; }
const fxNames = t => (menuVal("fx" + t + "_type") >= FX_TIMED ? fxAll(t) : FX.map(n => "fx" + t + "_" + n));
// nomi delle manopole secondo il tipo; il delay a tempo non usa Time (il tempo è la divisione)
function fxLabels(t) {
	const ty = menuVal("fx" + t + "_type");
	const l = (FX_LABELS[ty] || ["Amount", "Shape", "Damp"]).slice();
	outlet(0, "fxlabels", t, l[0], l[1], ty >= FX_TIMED ? l[2] : "Damp / Sweep");   // nomi nei menu della matrice
	if (ty === 9 && menuVal("fx" + t + "_sync") > 0) l[0] = "synced";
	["a", "b", "c"].forEach((k, i) => { const o = obj("fx" + t + "_" + k); if (o) o.message("_parameter_shortname", l[i]); });
}
function fxsel(t) {
	t = Math.round(t);
	if (!(t >= 1 && t <= 8)) return;
	fxLabels(t);
	const br = obj("smpbrowser"), cp = obj("smpcdp");   // con browser o CDP aperti il pannello resta nascosto
	if (t === selT && !(t > NSND && ((br && !br.hidden) || (cp && !cp.hidden)))) show();
}
let selT = 1;
let shown = [];          // controlli visibili ora

function obj(name) { return PATCHER.getnamed(name) || null; }
function engineOf(t) {
	const m = obj("snd" + t + "_engine");
	if (!m) return 0;
	const v = m.getvalueof();
	return Math.round(+(Array.isArray(v) ? v[0] : v)) || 0;
}
function setHidden(o, h) { if (o) o.hidden = h ? 1 : 0; }

// nomi dei controlli da mostrare per la traccia t
function groupNames(t) {
	if (t < 1 || t > NSND) return smpNames(t).concat(fxNames(t));
	const e = engineOf(t), names = ["snd" + t + "_engine"].concat(fxNames(t));
	for (let k = 1; k <= MAXK; k++) {
		const n = "snd" + t + "_" + e + "_" + k;
		if (!obj(n)) break;
		names.push(n);
	}
	return names;
}

function show() {
	for (const n of shown) setHidden(obj(n), true);
	shown = groupNames(selT);
	for (const n of shown) setHidden(obj(n), false);
	paint();
}

// ---- motore interno spento (traccia sul MIDI esterno): controlli del pannello in grigio ----
const midiCh = new Array(9).fill(0);       // canale MIDI per traccia (0 = off, motore interno acceso)
const GREY = [0.42, 0.42, 0.42, 1];
// attributi di colore per classe; i valori originali si salvano al primo grigio
const COLOR_ATTRS = { 'live.dial': ['activedialcolor', 'activeneedlecolor'], 'live.tab': ['activebgoncolor'],
	'live.text': ['activebgoncolor'], 'live.numbox': ['activeslidercolor'] };
const orig = {};
const TITLE = 'Sound of the selected track';
function tint(n, off) {
	const o = obj(n);
	const attrs = o && COLOR_ATTRS[o.maxclass];
	if (!attrs) return;
	if (off && !orig[n]) { orig[n] = {}; for (const a of attrs) orig[n][a] = o.getattr(a); }
	if (!orig[n]) return;
	for (const a of attrs) o.setattr(a, ...(off ? GREY : orig[n][a]));
}
function paint() {
	const c = midiCh[selT] || 0;
	for (const n of shown) tint(n, c > 0);
	if (selT > NSND) { const v = obj("s" + selT + "_view"); if (v) v.message("dim", c > 0 ? 1 : 0); }
	const ti = obj('sndtitle');
	if (ti) ti.message('set', c > 0 ? TITLE + '  ·  internal sound OFF (MIDI out ch ' + c + ')' : TITLE);
}
function midich(t, c) {
	t = Math.round(t); c = Math.round(c);
	if (t < 1 || t > 8) return;
	midiCh[t] = c;
	if (t === selT) paint();
}

// al caricamento: nasconde tutto, mostra la traccia selezionata, allinea motore e voci ai menu
function init() {
	for (let t = 1; t <= NSND; t++) {
		setHidden(obj("snd" + t + "_engine"), true);
		for (let e = 0; e < 5; e++)
			for (let k = 1; k <= MAXK; k++) setHidden(obj("snd" + t + "_" + e + "_" + k), true);
		const e = engineOf(t);
		outlet(1, t, "engine", e);
		outlet(0, "eng", t, e);
	}
	for (const t of [7, 8]) for (const n of smpNames(t)) setHidden(obj(n), true);
	for (let t = 1; t <= 8; t++) { for (const n of fxAll(t)) setHidden(obj(n), true); fxLabels(t); }
	shown = [];
	show();
}

function sel(t) {
	t = Math.round(t);
	if (t < 1 || t > 8 || t === selT) return;
	selT = t;
	setHidden(obj("smpbrowser"), true);   // browser e pannello CDP valgono per il sampler da cui sono stati aperti
	setHidden(obj("smpcdp"), true);
	show();
}

function engsel(t, e) {
	t = Math.round(t); e = Math.round(e);
	outlet(0, "eng", t, e);
	if (t === selT) show();
}

function anything() { }   // gli altri messaggi del motore non servono
function list() { }
function msg_int(v) { }
function msg_float(v) { }
