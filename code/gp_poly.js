// gp_poly.js - Cex_GenPerf_001
// Allocatore di voci della voce polifonica gp.poly~ (oggetto [v8]), davanti a [mc.gen~ gp_synth @chans 8].
// Usata dalle tre tracce synth: 1-2 con argomento "mono" (gp.poly~ mono), 3 senza.
// Ogni canale MC è una copia del synth mono (stessi motori e parametri della voce gp.synth~).
//
// Ingresso (dal motore, senza numero di traccia):
//   note <n>             nota singola (la manda il motore per ogni colpo; serve anche al CV)
//   notes <n1> <n2> ...  accordo del colpo (arriva dopo note e la sostituisce)
//   gate <vel> <ms>      suona le note in attesa: una voce per nota
//   tutto il resto       (mod, engine, parametri del pannello Sound, amount m_* della matrice)
//                        passa invariato al mc.gen~, cioè a tutte le voci
// Uscita 0: messaggi per mc.gen~ (setvalue <voce> <param> <valore> per le singole voci)
// Uscita 1: guadagno di uscita al caricamento: 1 con "mono" (stesso livello del vecchio synth mono), 0.5 senza
//
// Scelta della voce: quella che si è liberata da più tempo (gate finito), così le code di release
// delle note precedenti durano il più possibile; se sono tutte occupate ruba la più vecchia.

autowatch = 1;
inlets = 1;
outlets = 2;

const NV = 8;
// argomento "mono" (tracce 1-2): la nota singola (chord 1) suona sempre sulla voce 1, come il vecchio synth
// mono, così il glide va da una nota alla successiva; gli accordi usano le voci libere
const MONO = jsarguments.length > 1 && String(jsarguments[1]) === "mono";
let pending = [];
const endAt = new Array(NV).fill(0);   // fine del gate di ogni voce (ms, Date.now())
const cnt = new Array(NV).fill(0);     // contatore trig per voce: ogni cambio è una nota

function note(n) { pending = [n]; }
function notes() { pending = arrayfromargs(arguments); }

function pick() {
	let best = 0;
	for (let v = 1; v < NV; v++) if (endAt[v] < endAt[best]) best = v;
	return best;
}

function gate(vel, ms) {
	const now = Date.now();
	for (const n of pending) {
		const v = MONO && pending.length === 1 ? 0 : pick();
		endAt[v] = now + ms;
		const ch = v + 1;
		outlet(0, "setvalue", ch, "note", n);
		outlet(0, "setvalue", ch, "vel", vel);
		outlet(0, "setvalue", ch, "glen", ms);
		outlet(0, "setvalue", ch, "trig", ++cnt[v]);	}
}

function anything() {
	outlet(0, messagename, ...arrayfromargs(arguments));
}

// guadagno dopo il mixdown: le tracce mono restano al livello di prima, la poly lascia margine agli accordi
function loadbang() { outlet(1, MONO ? 1 : 0.5); }
