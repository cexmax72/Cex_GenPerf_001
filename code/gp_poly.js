// gp_poly.js - Cex_GenPerf_001
// Allocatore di voci della voce polifonica gp.poly~ (oggetto [v8]), davanti a [mc.gen~ gp_synth @chans 8].
// Ogni canale MC è una copia del synth mono (stessi motori e parametri della voce gp.synth~).
//
// Ingresso (dal motore, senza numero di traccia):
//   note <n>             nota singola (la manda il motore per ogni colpo; serve anche al CV)
//   notes <n1> <n2> ...  accordo del colpo (arriva dopo note e la sostituisce)
//   gate <vel> <ms>      suona le note in attesa: una voce per nota
//   tutto il resto       (mod, engine, parametri del pannello Sound, amount m_* della matrice)
//                        passa invariato al mc.gen~, cioè a tutte le voci
// Uscita 0: messaggi per mc.gen~ (setvalue <voce> <param> <valore> per le singole voci)
//
// Scelta della voce: quella che si è liberata da più tempo (gate finito), così le code di release
// delle note precedenti durano il più possibile; se sono tutte occupate ruba la più vecchia.

autowatch = 1;
inlets = 1;
outlets = 1;

const NV = 8;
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
		const v = pick();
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
