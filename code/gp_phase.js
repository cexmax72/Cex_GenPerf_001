// gp_phase.js - Cex_GenPerf_001
// Phasing "in place" (oggetto [v8]): quando la traccia selezionata è una copia, le manopole del modulo Rhythm
// che non usa (steps, hits, rotate, div, range, loop, lock, chord, arp, thirds / sets) lasciano il posto a quelle del phasing.
// I controlli sono sovrapposti nella patch: questo script li trova per nome e li mostra o nasconde.
//
// Inlet 0: messaggi dell'outlet 1 di gp_engine.js: d phase|src set <v>, phnext <giri>
// Outlet 0: set <testo> verso il commento "next slip"

autowatch = 1;
inlets = 1;
outlets = 1;

const OWN = ["len", "hits", "rot", "div", "range", "loop", "lock", "chord", "arp", "sets"];
const PHASE = ["src", "every", "slip", "offs", "hold", "resync", "stay", "phnext"];
const PATCHER = this.patcher;
let on = -1, src = 1, next = 0;

function obj(name) { return PATCHER.getnamed(name) || null; }
function show(names, v) { for (const n of names) { const o = obj(n); if (o) o.hidden = v ? 0 : 1; } }
function texts() {
	const ti = obj("rhytitle");
	if (ti) ti.message("set", on === 1 ? "Rhythm · melody: follows track " + src : "Rhythm · melody of the selected track");
	outlet(0, "set", next > 0 ? "next slip in " + next + (next > 1 ? " cycles" : " cycle") : "holding");
}
function d(name, s, v) {
	if (s !== "set") return;
	if (name === "phase") {
		v = v ? 1 : 0;
		if (v === on) return;
		on = v;
		show(on ? OWN : PHASE, false);
		show(on ? PHASE : OWN, true);
		texts();
	} else if (name === "src") { if (src !== v) { src = v; texts(); } }
}
function phnext(n) { if (n !== next) { next = n; texts(); } }

function anything() { }   // gli altri messaggi del motore non servono
function list() { }
