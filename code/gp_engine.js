// gp_engine.js - Cex_GenPerf_001
// Sequencer generativo a 8 tracce per l'oggetto [v8] di Max 9.
// Ogni traccia produce tre "segnali": nota (CV pitch), gate e mod (terzo CV).
//
// Ingresso (inlet 0):
//   bang                 un passo di clock (1/16)
//   steptime <ms>        durata in ms di un 1/16 (serve per la lunghezza dei gate)
//   p <t> <param> <v>    imposta un parametro della traccia t (1..8)
//   g root <0..11>       tonica globale
//   g scale <0..9>       scala globale (vedi SCALES; 9 = custom, le note scelte sulla tastiera)
//   g key <0..11>        accende o spegne una nota della scala (tastiera dell'interfaccia, C = 0)
//   h home|away <i>      armonia: insieme "casa" e insieme "lontano" (indice in SETS)
//   h twin 1             Away = gemello di Home; se lo è già, o se Home non ne ha, la coppia di gemelli successiva
//   h where <0|1>        0 = Home, 1 = Away: dalla prossima battuta (subito se il clock è fermo); h toggle = l'altro
//   h hb|ab <0..16>      battute di Home e di Away prima del cambio automatico (0 in uno dei due = cambio solo a mano)
//   h open|flip|fit <0|1>   accordo largo · un accordo su due a specchio · note avvicinate alla scala
//   rnd <t>              rimescola ritmo e registro della traccia t
//   dlabels <t> <A> <B> <C> <D>   nomi delle manopole del sampler t nella modalità corrente (per i menu della matrice)
//   eng <t> <e>          motore della voce della traccia t (1-6, pannello Sound): cambia le destinazioni della matrice
//   fxlabels <t> <a> <b> <c>      nomi delle manopole dello slot FX secondo l'effetto (gp_sound.js)
//   sel <t>              seleziona la traccia mostrata nel pannello di dettaglio
//   ps <param> <v>       imposta un parametro della traccia selezionata
//                        (m1d … m5d <i> = destinazione dello slot di modulazione, indice in dests();
//                         m1a … m5a <-100..100> = amount in %)
//                        (ratei <0..11> = rate della mod come indice di RATES: 1/16 ... 4/1)
//   ps resync 1          traccia in phasing: subito all'unisono con l'originale
//   reset                riporta tutte le tracce al passo 0
//   dump                 rimanda all'interfaccia tutti i valori correnti
//   savestate | loadstate   preset (gp_preset.js): scrive / legge lo stato nel dict gp_engstate
//
// Uscite:
//   outlet 0  <t> note <0..127>
//             <t> notes <n1> .. <n4>     accordo del colpo (solo tracce POLY, dopo note; parametro chord)
//             <t> gate <vel 0..1> <durata ms>
//             <t> mod <0..1>
//             <t> m_<param> <amount>     matrice di modulazione: somma degli amount (-5..5) per parametro della voce
//                                        (synth e drum: m_<motore>_<param>, sampler: m_A … m_freeze)
//             <t> fxm <m_fxa|m_fxb|m_fxmix|m_fxc|m_fxsync> <amount>, <t> fxm modv <0..1>   verso lo slot FX
//   outlet 1  (interfaccia)
//             <t> <param> set <v>        valori di ogni traccia (panoramica)
//             d <param> set <v>          valori della traccia selezionata (pannello di dettaglio)
//             sel <t>                    traccia selezionata
//             g <param> set <v>          root / scala
//             g keys <root> <12 x 0/1>   note accese della scala (tastiera)
//             d m1d clear | append <nome> | set <i>   destinazioni del pannello Modulation
//             play <pos1..pos8> <hit1..hit8>   passo corrente e colpi, a ogni bang
//             h <param> set <v>          armonia (home away where hb ab open flip fit)
//             hleft <n>                  battute al prossimo cambio automatico (0 = a mano), hpend <-1|0|1> cambio in attesa
//             hchord <t> <n1> …          accordo da insieme appena suonato dalla traccia t
//             phnext <n>                 phasing della traccia selezionata: giri al prossimo slittamento (0 = fermo)

autowatch = 1;
inlets = 1;
outlets = 2;

const NT = 8;

const SCALES = [
	[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], // 0 cromatica
	[0, 2, 4, 5, 7, 9, 11],                 // 1 maggiore
	[0, 2, 3, 5, 7, 8, 10],                 // 2 minore naturale
	[0, 2, 3, 5, 7, 9, 10],                 // 3 dorica
	[0, 1, 3, 5, 7, 8, 10],                 // 4 frigia
	[0, 2, 4, 7, 9],                        // 5 pentatonica maggiore
	[0, 3, 5, 7, 10],                       // 6 pentatonica minore
	[0, 2, 3, 5, 7, 8, 11],                 // 7 minore armonica
	[0, 2, 4, 6, 8, 10]                     // 8 esatonale
];

// nome: [min, max]
const LIMITS = {
	len:   [1, 32],   // passi del pattern (polimetria: lunghezze diverse per traccia)
	hits:  [0, 32],   // colpi euclidei nel pattern
	rot:   [0, 31],   // rotazione del pattern
	prob:  [0, 100],  // probabilità % che un colpo suoni
	div:   [1, 16],   // divisione del clock (1 = ogni 1/16, 2 = ogni 1/8, ...)
	gate:  [1, 100],  // lunghezza del gate in % del passo
	loop:  [2, 16],   // lunghezza del registro Turing (bit)
	lock:  [0, 100],  // 100 = melodia bloccata in loop, 0 = casuale
	oct:   [0, 9],    // ottava base (nota = 12 * oct + ...)
	range: [0, 24],   // ampiezza melodica in gradi di scala (0 = nota fissa)
	chord: [1, 4],    // note per colpo, impilate per terze nella scala (solo le tracce polifoniche, POLY)
	sets:  [0, 1],    // accordo (tracce POLY): 0 = terze della scala, 1 = insieme di note (SETS)
	arp:   [0, 6],    // arpeggiatore (tracce POLY): 0 off, 1 up, 2 down, 3 up/down, 4 random, 5 up 2 ottave, 6 up/down 2 ottave
	mod:   [0, 5],    // sorgente mod: 0 S&H, 1 random lento, 2 LFO, 3 rampa, 4 inviluppo, 5 steps (16 passi disegnati)
	rate:  [1, 64],   // velocità della sorgente mod (in passi)
	mute:  [0, 1],
	solo:  [0, 1],   // se almeno una traccia è in solo, suonano solo le tracce in solo
	// phasing: la traccia copia colpi e note di un'altra (src) e slitta di slip passi ogni every giri
	phase: [0, 1],
	src:   [1, 8],   // traccia originale (mai se stessa, mai una traccia che è già una copia)
	every: [1, 16],
	slip:  [-4, 4],  // positivo = la copia va avanti
	offs:  [0, 31],  // sfasamento corrente in passi, 0 = unisono (massimo len dell'originale - 1)
	hold:  [0, 1],   // 1 = lo sfasamento resta fermo
	stay:  [0, 1]    // 1 = si ferma da sola quando torna all'unisono
};
const PARAMS = Object.keys(LIMITS);

// rate della mod a tempo: valori in passi da 1/16 e nomi musicali (1/1 = una battuta)
const RATES = [1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64];
function rateIndex(v) {
	let best = 0;
	RATES.forEach((r, i) => { if (Math.abs(r - v) < Math.abs(RATES[best] - v)) best = i; });
	return best;
}

// Valori di partenza: tutte le tracce uguali e vuote (nessun colpo, nessuna melodia, nessuna modulazione)
const DEFAULT = { len: 16, hits: 0, rot: 0, prob: 100, div: 1, gate: 50, loop: 8, lock: 0, oct: 4, range: 0, chord: 1, sets: 0, arp: 0, mod: 0, rate: 16, mute: 0, solo: 0,
	phase: 0, src: 1, every: 4, slip: 1, offs: 0, hold: 0, stay: 0 };
const PHASE_PARAMS = ["phase", "src", "every", "slip", "offs", "hold", "stay"];
const LATER = PHASE_PARAMS.concat("sets");   // parametri che i preset più vecchi non hanno

// Matrice di modulazione: per ogni traccia 5 slot destinazione + amount. Le destinazioni sono i parametri
// del suono della voce (mandati come m_<nome> alla voce) e alcuni parametri del sequencer (applicati qui).
// Synth e drum: i parametri del motore scelto nel pannello Sound (SOUND_DESTS, generata dalla tabella
// other/gp_sounds_def.js); sampler: le manopole A-D (con il nome della modalità), Tune, Freeze.
const KIND = ["synth", "synth", "synth", "kick", "snare", "hat", "smp", "smp"];
// tracce con voce polifonica (gp.poly~): ricevono anche "notes" con l'accordo del colpo
const POLY = [1, 1, 1, 0, 0, 0, 0, 0];
const SMP = [0, 0, 0, 0, 0, 0, 1, 1];    // tracce con il sampler (ricevono stepnum)
// <SOUNDS> generato da other/genera_patch.js (tabella other/gp_sounds_def.js): non modificare a mano
const SOUND_DESTS = {"synth":[[["va_shape","Shape"],["va_detune","Detune"],["va_sub","Sub"],["va_noise","Noise"],["va_cut","Cutoff"],["va_reso","Reso"],["va_mode","Mode"],["va_fenv","F.Env"],["va_drive","Drive"],["va_glide","Glide"],["va_att","Attack"],["va_dec","Decay"],["va_sus","Sustain"],["va_rel","Release"]],[["fm_algo","Algo"],["fm_r1","Ratio 1"],["fm_r2","Ratio 2"],["fm_r3","Ratio 3"],["fm_r4","Ratio 4"],["fm_index","Index"],["fm_ienv","I.Env"],["fm_idec","I.Decay"],["fm_fb","Feedback"],["fm_glide","Glide"],["fm_att","Attack"],["fm_dec","Decay"],["fm_sus","Sustain"],["fm_rel","Release"]],[["pl_excite","Excite"],["pl_color","Color"],["pl_damp","Damping"],["pl_ring","Ring"],["pl_pos","Position"],["pl_detune","Detune"],["pl_glide","Glide"],["pl_att","Attack"],["pl_dec","Decay"],["pl_sus","Sustain"],["pl_rel","Release"]],[["mc_model","Model"],["mc_timbre","Timbre"],["mc_harm","Harmonics"],["mc_morph","Morph"],["mc_cut","Cutoff"],["mc_reso","Reso"],["mc_glide","Glide"],["mc_att","Attack"],["mc_dec","Decay"],["mc_sus","Sustain"],["mc_rel","Release"]],[["f6_algo","Algo"],["f6_r1","Ratio 1"],["f6_r2","Ratio 2"],["f6_r3","Ratio 3"],["f6_r4","Ratio 4"],["f6_r5","Ratio 5"],["f6_r6","Ratio 6"],["f6_index","Index"],["f6_idec","I.Decay"],["f6_fb","Feedback"],["f6_att","Attack"],["f6_dec","Decay"],["f6_sus","Sustain"],["f6_rel","Release"]]],"kick":[[["k8_tune","Tune"],["k8_decay","Decay"],["k8_punch","Punch"],["k8_ptime","P.Time"],["k8_click","Click"],["k8_tone","Tone"],["k8_drive","Drive"]],[["k9_tune","Tune"],["k9_decay","Decay"],["k9_punch","Punch"],["k9_ptime","P.Time"],["k9_noise","Noise"],["k9_ndec","N.Decay"],["k9_ntone","N.Tone"],["k9_tone","Tone"],["k9_drive","Drive"]],[["kf_tune","Tune"],["kf_decay","Decay"],["kf_ratio","Ratio"],["kf_index","Index"],["kf_idec","I.Decay"],["kf_punch","Punch"],["kf_ptime","P.Time"],["kf_fb","Feedback"],["kf_drive","Drive"]]],"snare":[[["s8_tune","Tune"],["s8_ratio","Ratio"],["s8_tdec","T.Decay"],["s8_ndec","N.Decay"],["s8_mix","Mix"],["s8_color","Color"],["s8_snap","Snap"],["s8_drive","Drive"]],[["s9_tune","Tune"],["s9_tdec","T.Decay"],["s9_punch","Punch"],["s9_ptime","P.Time"],["s9_ndec","N.Decay"],["s9_ntone","N.Tone"],["s9_nq","N.Q"],["s9_mix","Mix"],["s9_snap","Snap"]],[["sc_tone","Tone"],["sc_q","Q"],["sc_spread","Spread"],["sc_bursts","Bursts"],["sc_bdec","B.Decay"],["sc_decay","Decay"],["sc_mix","Mix"],["sc_drive","Drive"]]],"hat":[[["h8_tone","Tone"],["h8_decay","Decay"],["h8_reso","Reso"],["h8_metal","Metal"],["h8_spread","Spread"],["h8_att","Attack"],["h8_drive","Drive"]],[["hn_freq","Freq"],["hn_q","Q"],["hn_decay","Decay"],["hn_hp","HP"],["hn_att","Attack"],["hn_shape","Shape"],["hn_drive","Drive"]],[["hf_tone","Tone"],["hf_ratio","Ratio"],["hf_index","Index"],["hf_fb","Feedback"],["hf_decay","Decay"],["hf_hp","HP"],["hf_att","Attack"]]]};
const ENG_DEFAULT = [0,3,2,0,0,0,0,0];
// </SOUNDS>
const VOICE_DESTS = {
	smp: [["A", "Knob A"], ["B", "Knob B"], ["C", "Knob C"], ["D", "Knob D"], ["tune", "Tune"], ["freeze", "Freeze"]]
};
const SEQ_DESTS = [["prob", "Seq prob"], ["gate", "Seq gate"], ["range", "Seq range"]];
// slot FX della traccia (gp_fx.genexpr). In fondo all'elenco: gli slot dei preset salvano l'indice della destinazione
const FX_DESTS = ["fxa", "fxb", "fxmix", "fxc", "fxsync"];
const FX_LAB = ["Amount", "Shape", "Damp / Sweep"];
function fxDests(i) {
	const l = (tracks[i] && tracks[i].fxlab) || FX_LAB;
	return [["fxa", "FX " + l[0]], ["fxb", "FX " + l[1]], ["fxmix", "FX Mix"], ["fxc", "FX " + l[2]], ["fxsync", "FX Sync"]];
}
const NSLOT = 5;
// destinazioni della voce con i nomi da mostrare: per il sampler le manopole A-D prendono il nome
// del parametro nella modalità corrente (dlabels dal sampler)
function voiceDests(i) {
	if (KIND[i] !== "smp") return SOUND_DESTS[KIND[i]][(tracks[i] && tracks[i].eng) || 0] || [];
	const lab = tracks[i] && tracks[i].dlab;
	return VOICE_DESTS[KIND[i]].map(([n, l]) => {
		const k = "ABCD".indexOf(n);
		return [n, lab && k >= 0 && lab[k] ? lab[k] : l];
	});
}
function dests(i) { return [["none", "none"]].concat(voiceDests(i), SEQ_DESTS, fxDests(i)); }

const glob = { root: 0, scale: 0, mask: new Array(12).fill(1) };   // cromatica: tutte le note accese

// ---- armonia: accordi da insiemi di note, in semitoni sopra la nota della melodia (Allen, Advanced Music Theory, cap. 10) ----
// I preset salvano l'indice: gli insiemi nuovi vanno in fondo. Stessa tabella in gp_harmony.js
const SETS = [[0, 1, 2], [0, 1, 3], [0, 1, 4], [0, 1, 5], [0, 1, 6], [0, 2, 4], [0, 2, 5], [0, 2, 6], [0, 2, 7], [0, 3, 6],
	[0, 3, 7], [0, 4, 8], [0, 1, 3, 7], [0, 1, 4, 6], [0, 1, 4, 8], [0, 1, 6, 7], [0, 2, 4, 7], [0, 2, 5, 7], [0, 2, 6, 8], [0, 3, 6, 9],
	[0, 1, 3, 4, 8], [0, 3, 4, 5, 8], [0, 1, 4, 5, 7], [0, 1, 2, 5, 8]];
// insiemi gemelli: stessi intervalli, forma diversa (né trasportati né capovolti l'uno nell'altro; Amiot, Music Through Fourier Space)
const TWINS = [[12, 13], [20, 21], [22, 23]];
const HLIM = { home: SETS.length - 1, away: SETS.length - 1, where: 1, hb: 16, ab: 16, open: 1, flip: 1, fit: 1 };
const HDEF = { home: 4, away: 16, where: 0, hb: 2, ab: 2, open: 1, flip: 1, fit: 0 };   // (016) e (0247)
const BAR = 16;
let harm = Object.assign({}, HDEF);
let hbar = -1, hpend = -1;   // battute già suonate dall'ultimo cambio (-1 = si conta dalla prossima), cambio in attesa
let lastBang = 0;
let stepms = 125;   // 120 BPM
let tick = 0;
let tracks = [];

function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)); }

// sorgente steps (idea dal LfoStepSeq di PreenFM2): 16 valori 0..1 disegnati nel pannello Modulation;
// il ciclo dei 16 passi dura "rate" (1/1 = una battuta: un passo a 1/16)
const NSEQ = 16;
const SEQ_DEFAULT = [1, 0, 0.5, 0, 0.75, 0, 0.25, 0, 1, 0, 0.5, 0, 0.75, 0, 0.25, 0];
function seqIndex(tr) { return Math.floor(tr.step * NSEQ / Math.max(1, tr.p.rate)) % NSEQ; }
function newTrack(i) {
	return {
		seq: SEQ_DEFAULT.slice(),                  // valori della sorgente steps
		p: Object.assign({}, DEFAULT),
		slots: Array.from({ length: NSLOT }, () => ({ d: 0, a: 0 })),
		step: 0,                                   // passi eseguiti da questa traccia
		reg: Math.floor(Math.random() * 65536),    // registro Turing
		modv: 0,
		hist: [],                                  // ultimi NHIST passi suonati (indice step % NHIST), per le copie in phasing
		last: [],                                  // ultimo evento di ogni posizione del pattern: resta dopo un reset
		flips: 0,                                  // accordi da insieme già suonati (uno su due a specchio)
		cyc: -1,                                   // giri dall'ultimo slittamento (-1 = si conta dal prossimo giro)
		eng: ENG_DEFAULT[i] || 0,                  // motore della voce (pannello Sound)
		lastmod: -1
	};
}

function init() {
	tracks = [];
	for (let i = 0; i < NT; i++) tracks.push(newTrack(i));
	tick = 0;
}
init();

// Colpo euclideo al passo s: distribuzione di Bresenham, equivalente a Bjorklund a meno di rotazione
function isHit(p, s) {
	const k = Math.min(p.hits, p.len);
	if (k <= 0) return false;
	return (((s + p.rot) * k) % p.len) < k;
}

// Avanza il registro Turing e restituisce un valore 0..1
function turing(tr) {
	const L = tr.p.loop;
	const mask = (1 << L) - 1;
	let bit = (tr.reg >> (L - 1)) & 1;
	if (Math.random() * 100 >= tr.p.lock) bit ^= 1;
	tr.reg = ((tr.reg << 1) | bit) & mask;
	const bits = Math.min(L, 8);
	return (tr.reg & ((1 << bits) - 1)) / ((1 << bits) - 1);
}

// intervalli dalla tonica delle note accese sulla tastiera, in ordine
function scaleSteps() {
	const sc = [];
	for (let i = 0; i < 12; i++) if (glob.mask[(glob.root + i) % 12]) sc.push(i);
	return sc;
}

// nota del colpo; add = gradi di scala sopra la nota (accordi: 2, 4, 6 = terza, quinta, settima)
// note di un giro dell'arpeggio (idea dall'arpeggiatore di PreenFM2 / midipal): l'accordo della traccia
// (chord note per terze), su 1 o 2 ottave, nell'ordine del modo
function arpNotes(tr, v, range, st) {
	const m = tr.p.arp, oct = m >= 5 ? 2 : 1;
	let up = [];
	for (let o = 0; o < oct; o++)
		for (const n of chordNotes(tr, v, range, tr.p.chord, st)) up.push(clamp(n + 12 * o, 0, 127));
	up = [...new Set(up)].sort((a, b) => a - b);
	if (m === 2) return up.reverse();
	if (m === 3 || m === 6) return up.concat(up.slice(1, -1).reverse());
	if (m === 4) {
		for (let k = up.length - 1; k > 0; k--) { const j = Math.floor(Math.random() * (k + 1)); [up[k], up[j]] = [up[j], up[k]]; }
	}
	return up;
}
function noteFor(tr, v, range, add = 0) {
	const p = tr.p;
	const sc = scaleSteps();
	if (sc.length === 0) return clamp((range === 0 ? 0 : glob.root) + 12 * p.oct, 0, 127);
	// nota fissa (drum): l'accordo sale per gli intervalli della scala dalla nota fissa
	if (range === 0) return clamp(12 * p.oct + 12 * Math.floor(add / sc.length) + sc[add % sc.length] - sc[0], 0, 127);
	const deg = Math.min(Math.floor(v * (range + 1)), range) + add;
	const n = glob.root + 12 * p.oct + 12 * Math.floor(deg / sc.length) + sc[deg % sc.length];
	return clamp(n, 0, 127);
}

// insieme da usare per un accordo nuovo della traccia (null = terze). Resta nell'evento: una copia in phasing lo rilegge
function newSet(tr) {
	if (!tr.p.sets) return null;
	return { i: harm.where ? harm.away : harm.home, flip: harm.flip ? tr.flips++ % 2 : 0, open: harm.open, fit: harm.fit };
}
// nota della scala accesa più vicina (prima sotto, poi sopra), possibilmente non ancora usata nell'accordo (used):
// altrimenti due note a un semitono finirebbero sulla stessa e l'accordo si svuoterebbe
function toScale(n, used) {
	for (const again of [false, true]) for (let d = 0; d <= 6; d++) for (const x of [n - d, n + d]) {
		const pc = mod(x, 12);
		if (glob.mask[pc] && (again || !used.includes(pc))) return x;
	}
	return n;
}
// le note di un accordo di cnt note: terze della scala, o l'insieme trasportato sulla nota della melodia.
// Oltre le note dell'insieme si ricomincia un'ottava sopra; open alza di un'ottava una nota su due
function chordNotes(tr, v, range, cnt, st) {
	const ch = [];
	if (!st) {
		for (let c = 0; c < cnt; c++) ch.push(noteFor(tr, v, range, 2 * c));
		return ch;
	}
	const root = noteFor(tr, v, range), set = SETS[st.i], L = set.length, top = set[L - 1];
	if (cnt === LIMITS.chord[1]) cnt = Math.max(cnt, L);   // chord al massimo = tutto l'insieme, anche di cinque note
	const tones = [], used = [];
	for (let k = 0; k < L; k++) {
		let n = root + (st.flip ? top - set[L - 1 - k] : set[k]);
		if (k && st.fit) n = toScale(n, used);   // la nota della melodia resta com'è
		tones.push(n); used.push(mod(n, 12));
	}
	for (let c = 0; c < cnt; c++) ch.push(clamp(tones[c % L] + 12 * Math.floor(c / L) + (st.open && c % 2 ? 12 : 0), 0, 127));
	return [...new Set(ch)].sort((a, b) => a - b);
}

function updateMod(tr, hit) {
	const p = tr.p;
	switch (p.mod) {
		case 0: // sample & hold sui colpi
			if (hit) tr.modv = Math.random();
			break;
		case 1: // random lento (passeggiata casuale)
			tr.modv = clamp(tr.modv + (Math.random() - 0.5) * (2 / p.rate), 0, 1);
			break;
		case 2: { // LFO triangolare, periodo = rate passi
			const ph = (tr.step % p.rate) / p.rate;
			tr.modv = 1 - Math.abs(2 * ph - 1);
			break;
		}
		case 3: // rampa sul pattern
{
			const L = patLen(tr);
			tr.modv = (tr.step % L) / Math.max(1, L - 1);
			}
			break;
		case 4: // inviluppo: 1 sul colpo, poi decade
			tr.modv = hit ? 1 : tr.modv * (1 - 1 / p.rate);
			break;
		case 5: // steps: il valore del passo corrente dei 16 disegnati
			tr.modv = tr.seq[seqIndex(tr)];
			break;
	}
}

// ---- phasing (idea da Steve Reich; Allen, Advanced Music Theory, cap. 12) ----
// La copia non ricalcola niente: rilegge gli eventi già suonati dall'originale. Andare avanti di offs passi
// equivale a leggere (len - offs) passi indietro, quindi se l'originale cambia melodia la copia fa un canone.
const NHIST = 64;   // almeno il doppio di len massimo
function mod(a, b) { return ((a % b) + b) % b; }
function source(tr) { return tr.p.phase ? tracks[tr.p.src - 1] : null; }
function patLen(tr) { const so = source(tr); return so ? so.p.len : tr.p.len; }
function isFollowed(i) { return tracks.some(tr => tr.p.phase && tr.p.src === i + 1); }
function validSource(i, v) { return !!tracks[v - 1] && v - 1 !== i && !tracks[v - 1].p.phase; }
// originale valido più vicino a v, prima nella direzione dir (0 = nessuno)
function nearSource(i, v, dir) {
	for (const d of [dir, -dir]) for (let k = v; k >= 1 && k <= NT; k += d) if (validSource(i, k)) return k;
	return 0;
}

// evento dell'originale d passi fa. Se non c'è (dopo un reset o un recall) vale l'ultimo suonato in quella
// posizione, altrimenti il pattern con la nota del registro
function past(so, n) {
	const L = so.p.len, e = so.hist[mod(n, NHIST)];
	if (n >= 0 && e && e.n === n) return e;
	const s = mod(n, L), l = so.last[s];
	if (l && l.len === L) return l;
	const bits = Math.min(so.p.loop, 8), m = (1 << bits) - 1;
	return { n, s, len: L, hit: isHit(so.p, s), v: (so.reg & m) / m, range: so.p.range, chord: 1, arp: -1,
		oct: so.p.oct, vel: s % 4 === 0 ? 1.0 : 0.7 };
}

// inizio di un giro dell'originale: conta i giri e slitta
function slide(i, L) {
	const p = tracks[i].p, tr = tracks[i];
	if (p.hold || p.slip === 0) { tr.cyc = 0; return; }
	if (++tr.cyc < p.every) return;
	tr.cyc = 0;
	p.offs = mod(p.offs + p.slip, L);
	echo(i + 1, "offs");
	if (p.offs === 0 && p.stay) { p.hold = 1; echo(i + 1, "hold"); }
}

let lastNext = -1;
function sendNext(force) {
	const tr = tracks[selected - 1], p = tr.p;
	const v = !p.phase || p.hold || p.slip === 0 ? 0 : Math.max(1, p.every - Math.max(0, tr.cyc));
	if (force || v !== lastNext) { lastNext = v; outlet(1, "phnext", v); }
}

function sendMod(i, hit) {
	const tr = tracks[i];
	updateMod(tr, hit);
	if (Math.abs(tr.modv - tr.lastmod) > 0.001) {
		outlet(0, i + 1, "mod", tr.modv);
		outlet(0, i + 1, "fxm", "modv", tr.modv);
		tr.lastmod = tr.modv;
	}
}

// passo di una traccia normale
function stepOwn(i, live, pos, hits) {
	const tr = tracks[i], p = tr.p;
	const s = tr.step % p.len;
	pos[i] = s;
	// destinazioni del sequencer nella matrice: prob, gate e range seguono la mod del passo precedente
	const ms = modSums(tr);
	const prob = clamp(p.prob + (ms.prob || 0) * tr.modv * 100, 0, 100);
	const gatep = clamp(p.gate + (ms.gate || 0) * tr.modv * 100, 1, 100);
	const range = clamp(Math.round(p.range + (ms.range || 0) * tr.modv * 24), 0, 24);
	// una traccia seguita continua a generare anche quando è in mute, così la copia non si ferma
	const raw = isHit(p, s) && (live || isFollowed(i)) && Math.random() * 100 < prob;
	const hit = raw && live;
	sendMod(i, hit);
	const ev = { n: tr.step, s, len: p.len, hit: raw, v: 0, range, chord: POLY[i] ? p.chord : 1, arp: -1, st: null, oct: p.oct,
		vel: (s % 4 === 0) ? 1.0 : 0.7 };   // accento sui quarti del pattern
	if (raw) {
		if (hit && SMP[i]) outlet(0, i + 1, "stepnum", s);   // sampler: passo del pattern (slice in modo step)
		if (POLY[i] && p.arp > 0) {
			// arpeggiatore: ogni colpo suona la nota successiva dell'accordo; a fine giro accordo nuovo
			if (!tr.arpN || tr.arpI >= tr.arpN.length) { tr.arpN = arpNotes(tr, turing(tr), range, newSet(tr)); tr.arpI = 0; }
			ev.arp = tr.arpN[tr.arpI++];
		} else {
			ev.v = turing(tr);
			if (POLY[i]) ev.st = newSet(tr);
		}
		if (hit) { play_(i, ev, stepms * p.div * gatep / 100); hits[i] = 1; }
	}
	tr.hist[tr.step % NHIST] = ev;
	tr.last[s] = ev;
	tr.step++;
}

// passo di una copia, dopo quello del suo originale
function stepPhase(i, live, pos, hits) {
	const tr = tracks[i], p = tr.p, so = source(tr);
	const n = so.step - 1, L = so.p.len;
	if (n % L === 0) slide(i, L);
	pos[i] = n % L;
	const ms = modSums(tr);
	const prob = clamp(p.prob + (ms.prob || 0) * tr.modv * 100, 0, 100);
	const gatep = clamp(p.gate + (ms.gate || 0) * tr.modv * 100, 1, 100);
	const ev = past(so, n - mod(-p.offs, L));
	const hit = ev.hit && live && Math.random() * 100 < prob;
	sendMod(i, hit);
	if (hit) {
		if (SMP[i]) outlet(0, i + 1, "stepnum", ev.s);
		play_(i, ev, stepms * so.p.div * gatep / 100);
		hits[i] = 1;
	}
	tr.step++;
}

// suona l'evento con la voce i, nell'ottava della traccia i
function play_(i, ev, dur) {
	const tr = tracks[i];
	if (ev.arp >= 0) outlet(0, i + 1, "note", clamp(ev.arp + 12 * (tr.p.oct - ev.oct), 0, 127));
	else {
		outlet(0, i + 1, "note", noteFor(tr, ev.v, ev.range));
		if (POLY[i]) {
			const ch = chordNotes(tr, ev.v, ev.range, ev.chord, ev.st);
			outlet(0, i + 1, "notes", ...ch);
			if (ev.st) outlet(1, "hchord", i + 1, ...ch);
		}
	}
	outlet(0, i + 1, "gate", ev.vel, Math.max(5, dur));
}

// ---- Home e Away ----
function setWhere(v) {
	hpend = -1;
	if (v === harm.where) return;
	harm.where = v;
	newArps();
	outlet(1, "h", "where", "set", v);
}
function newArps() { for (const tr of tracks) if (tr.p.sets) tr.arpN = null; }   // l'arpeggio riparte con l'insieme nuovo
// inizio di una battuta: cambio chiesto a mano, oppure automatico
function harmBar() {
	if (hpend >= 0) { setWhere(hpend); hbar = 0; }
	else if (++hbar > 0 && harm.hb && harm.ab && hbar >= (harm.where ? harm.ab : harm.hb)) { setWhere(1 - harm.where); hbar = 0; }
	sendLeft();
}
let lastLeft = "";
function sendLeft(force) {
	const n = harm.hb && harm.ab ? Math.max(1, (harm.where ? harm.ab : harm.hb) - Math.max(0, hbar)) : 0;
	if (!force && lastLeft === n + " " + hpend) return;
	lastLeft = n + " " + hpend;
	outlet(1, "hleft", n);
	outlet(1, "hpend", hpend);
}
function sendHarm() {
	for (const n in HLIM) outlet(1, "h", n, "set", harm[n]);
	sendLeft(true);
}
function twin() {
	const k = TWINS.findIndex(p => p.includes(harm.home));
	const mate = k < 0 ? -1 : TWINS[k][1 - TWINS[k].indexOf(harm.home)];
	if (mate >= 0 && harm.away !== mate) { h("away", mate); return; }
	const p = TWINS[(k + 1) % TWINS.length];
	h("home", p[0]); h("away", p[1]);
}
function h(name, v) {
	if (name === "twin") { twin(); return; }
	if (name === "toggle") { name = "where"; v = 1 - (hpend >= 0 ? hpend : harm.where); }
	if (!(name in HLIM)) { post("gp_engine: unknown harmony parameter " + name + "\n"); return; }
	v = clamp(Math.round(+v) || 0, 0, HLIM[name]);
	if (name === "where") {
		if (v === harm.where) hpend = -1;                                                  // ripensamento
		else if (Date.now() - lastBang > Math.max(400, 3 * stepms)) { setWhere(v); hbar = -1; }   // clock fermo: subito
		else hpend = v;
	} else {
		harm[name] = v;
		if (name !== "hb" && name !== "ab") newArps();
		outlet(1, "h", name, "set", v);
	}
	sendLeft();
}

function bang() {
	lastBang = Date.now();
	if (tick % BAR === 0) harmBar();
	const anySolo = tracks.some(tr => tr.p.solo);
	const live = p => !p.mute && (!anySolo || !!p.solo);
	const pos = new Array(NT).fill(-1);   // -1 = traccia ferma in questo tick (divisore)
	const hits = new Array(NT).fill(0);
	for (let i = 0; i < NT; i++) {
		const p = tracks[i].p;
		if (!p.phase && tick % p.div === 0) stepOwn(i, live(p), pos, hits);
	}
	for (let i = 0; i < NT; i++) {        // le copie dopo tutti gli originali
		const p = tracks[i].p;
		if (p.phase && tick % source(tracks[i]).p.div === 0) stepPhase(i, live(p), pos, hits);
	}
	tick++;
	outlet(1, "play", ...pos, ...hits);
	const ts = tracks[selected - 1];
	// passo della sorgente steps appena usato (tr.step è già avanzato), per la vista del pannello Modulation
	if (ts.p.mod === 5 && pos[selected - 1] >= 0)
		outlet(1, "seqpos", Math.floor((ts.step - 1) * NSEQ / Math.max(1, ts.p.rate)) % NSEQ);
	sendNext();
}

let selected = 1;

function sel(t) {
	if (!tracks[t - 1]) return;
	selected = t;
	outlet(1, "sel", t);
	dumpDetail();
}

function ps(name, v) { p(selected, name, v); }
// sorgente steps della traccia selezionata: modseq <passo 0..15> <valore 0..1>
function modseq(k, v) {
	const tr = tracks[selected - 1];
	k = Math.round(k);
	if (!tr || k < 0 || k >= NSEQ) return;
	tr.seq[k] = clamp(+v || 0, 0, 1);
	sendSeq();
}
function sendSeq() { outlet(1, "seq", ...tracks[selected - 1].seq); }

function steptime(ms) { if (ms > 0) stepms = ms; }

// somma degli amount (in unità: 100% = 1) per destinazione
function modSums(tr) {
	const sums = {};
	const ds = dests(tracks.indexOf(tr));
	for (const sl of tr.slots) {
		if (sl.d <= 0 || sl.a === 0) continue;
		const n = ds[sl.d][0];
		sums[n] = (sums[n] || 0) + sl.a / 100;
	}
	return sums;
}

// manda alla voce gli amount di tutte le sue destinazioni (0 dove non c'è modulazione)
function sendVoiceMods(i) {
	const sums = modSums(tracks[i]);
	for (const [n] of voiceDests(i)) outlet(0, i + 1, "m_" + n, sums[n] || 0);
	for (const n of FX_DESTS) outlet(0, i + 1, "fxm", "m_" + n, sums[n] || 0);
}

function slot(t, name, v) {
	const tr = tracks[t - 1];
	const k = +name[1] - 1;
	if (name[2] === "d") tr.slots[k].d = clamp(Math.round(v), 0, dests(t - 1).length - 1);
	else tr.slots[k].a = clamp(Math.round(v), -100, 100);
	sendVoiceMods(t - 1);
	if (t === selected) outlet(1, "d", name, "set", name[2] === "d" ? tr.slots[k].d : tr.slots[k].a);
}

function p(t, name, v) {
	if (/^m[1-5][da]$/.test(name) && tracks[t - 1]) { slot(t, name, v); return; }
	if (name === "resync") { p(t, "offs", 0); return; }
	if (name === "ratei") { name = "rate"; v = RATES[Math.max(0, Math.min(RATES.length - 1, Math.round(v)))]; }
	const tr = tracks[t - 1];
	if (!tr || !(name in LIMITS)) { post("gp_engine: unknown parameter " + t + " " + name + "\n"); return; }
	const lim = LIMITS[name];
	v = clamp(Math.round(v), lim[0], lim[1]);
	if (name === "phase") { setPhase(t - 1, v); return; }
	if (name === "src" && tr.p.phase) {
		v = nearSource(t - 1, v, v >= tr.p.src ? 1 : -1) || tr.p.src;
		if (v !== tr.p.src) { tr.p.src = v; tr.p.offs = 0; tr.cyc = -1; echo(t, "offs"); }   // originale nuovo: si riparte dall'unisono
	}
	if (name === "offs") { if (tr.p.phase) v = Math.min(v, patLen(tr) - 1); tr.cyc = -1; }
	if (name === "hold") tr.cyc = -1;
	if (name === "sets") {
		if (!POLY[t - 1]) v = 0;
		else if (v && !tr.p.sets && tr.p.chord === 1) { tr.p.chord = 4; echo(t, "chord"); }   // con una nota sola l'insieme non si sente
	}
	tr.p[name] = v;
	if (name === "sets" || name === "arp" || name === "chord") tr.arpN = null;   // l'arpeggio riparte con l'accordo nuovo
	echo(t, name);
	if (name === "len")   // originale più corto: lo sfasamento delle copie resta dentro il pattern
		tracks.forEach((f, i) => { if (source(f) === tr && f.p.offs >= v) { f.p.offs %= v; echo(i + 1, "offs"); } });
	if (t === selected && PHASE_PARAMS.includes(name)) sendNext(true);
}

// accende o spegne il phasing: parte dall'unisono con src, o con la traccia valida più vicina
function setPhase(i, on) {
	const tr = tracks[i], p = tr.p;
	if (on && !p.phase) {
		const so = isFollowed(i) ? 0 : nearSource(i, p.src, 1);
		if (so) {
			p.phase = 1; p.src = so; p.offs = 0; p.hold = 0; tr.cyc = -1;
		} else post("gp_engine: track " + (i + 1) + " is followed by another track, it cannot follow\n");
	} else if (!on && p.phase) {
		p.phase = 0;
		tr.step = Math.ceil(tick / p.div);   // il pattern proprio riprende dove sarebbe arrivato
	}
	for (const n of PHASE_PARAMS) echo(i + 1, n);
	if (i + 1 === selected) sendNext(true);
}

function echo(t, name) {
	const tr = tracks[t - 1];
	// l'eco aggiorna la panoramica; il pannello di dettaglio solo se la traccia è selezionata
	outlet(1, t, name, "set", tr.p[name]);
	if (t === selected) {
		outlet(1, "d", name, "set", tr.p[name]);
		if (name === "rate") outlet(1, "d", "ratei", "set", rateIndex(tr.p.rate));
	}
}

const CUSTOM = SCALES.length;   // indice della scala "custom" (note scelte sulla tastiera)

function presetMask(root, sc) {
	const m = new Array(12).fill(0);
	for (const iv of SCALES[sc]) m[(root + iv) % 12] = 1;
	return m;
}

// la scala preset che corrisponde alle note accese, oppure custom
function matchScale() {
	for (let sc = 0; sc < SCALES.length; sc++)
		if (presetMask(glob.root, sc).every((b, i) => b === glob.mask[i])) return sc;
	return CUSTOM;
}

function sendKeys() {
	outlet(1, "g", "keys", glob.root, ...glob.mask);
	outlet(1, "g", "scale", "set", glob.scale);
}

function g(name, v) {
	v = Math.round(v);
	if (name === "root") {
		const r = clamp(v, 0, 11);
		if (glob.scale < CUSTOM) glob.mask = presetMask(r, glob.scale);
		else glob.mask = glob.mask.map((_, i) => glob.mask[(i - (r - glob.root) + 24) % 12]);   // trasporta le note scelte
		glob.root = r;
	} else if (name === "scale") {
		glob.scale = clamp(v, 0, CUSTOM);
		if (glob.scale < CUSTOM) glob.mask = presetMask(glob.root, glob.scale);
	} else if (name === "key") {
		const k = clamp(v, 0, 11);
		glob.mask[k] = glob.mask[k] ? 0 : 1;
		glob.scale = matchScale();
	} else return;
	sendKeys();
}

function rnd(t) {
	const tr = tracks[t - 1];
	if (!tr || tr.p.phase) return;   // una copia non ha un pattern proprio da rimescolare
	tr.p.hits = 1 + Math.floor(Math.random() * Math.max(1, tr.p.len - 1));
	tr.p.rot = Math.floor(Math.random() * tr.p.len);
	tr.reg = Math.floor(Math.random() * 65536);
	dumpTrack(t - 1);
	if (t === selected) dumpDetail();
}

function reset() {
	tick = 0;
	for (const tr of tracks) { tr.step = 0; tr.hist = []; tr.cyc = -1; tr.flips = 0; }   // gli sfasamenti restano
	if (harm.hb && harm.ab) setWhere(0);   // con il cambio automatico si riparte da casa
	hbar = -1; hpend = -1;
	sendLeft();
}

function dumpTrack(i) {
	for (const name of PARAMS) outlet(1, i + 1, name, "set", tracks[i].p[name]);
}

function dumpDetail() {
	const tr = tracks[selected - 1];
	for (const name of PARAMS) outlet(1, "d", name, "set", tr.p[name]);
	outlet(1, "d", "ratei", "set", rateIndex(tr.p.rate));
	sendSeq();
	sendDestMenus();
	sendNext(true);
}

// pannello Modulation: destinazioni possibili per la voce della traccia selezionata, poi i valori degli slot
function sendDestMenus() {
	const tr = tracks[selected - 1];
	const ds = dests(selected - 1);
	tr.slots.forEach((sl, k) => {
		const n = "m" + (k + 1);
		outlet(1, "d", n + "d", "clear");
		for (const [, label] of ds) outlet(1, "d", n + "d", "append", label);
		outlet(1, "d", n + "d", "set", sl.d);
		outlet(1, "d", n + "a", "set", sl.a);
	});
}

// motore della voce cambiato dal pannello Sound: azzera la matrice sui parametri del motore vecchio,
// poi manda gli amount sui parametri del nuovo (gli slot sulle manopole tengono la
// posizione, quelli su sequencer e FX restano sulla loro destinazione)
function eng(t, e) {
	const i = t - 1, tr = tracks[i];
	if (!tr || KIND[i] === "smp") return;
	e = Math.round(e);
	if (!SOUND_DESTS[KIND[i]][e] || e === tr.eng) return;
	for (const [n] of voiceDests(i)) outlet(0, t, "m_" + n, 0);
	const nOld = voiceDests(i).length;
	tr.eng = e;
	const nNew = voiceDests(i).length;
	for (const sl of tr.slots) {
		if (sl.d > nOld) sl.d += nNew - nOld;
		else if (sl.d > nNew) sl.d = 0;
	}
	sendVoiceMods(i);
	if (t === selected) sendDestMenus();
}

function dlabels(t, ...labels) {
	const tr = tracks[t - 1];
	if (!tr || KIND[t - 1] !== "smp") return;
	tr.dlab = labels.map(String);
	if (t === selected) sendDestMenus();
}

// nomi delle manopole FX cambiati (tipo di effetto): aggiorna i menu della matrice
function fxlabels(t, ...labels) {
	const tr = tracks[t - 1];
	if (!tr || labels.length < 3) return;
	const l = labels.map(String);
	if (tr.fxlab && l.every((x, k) => x === tr.fxlab[k])) return;
	tr.fxlab = l;
	if (t === selected) sendDestMenus();
}

// ---- preset (gp_preset.js): stato in JSON nel dict gp_engstate, chiave "json" ----
// parametri e matrice delle tracce, registro Turing (la melodia), tonica, scala e note accese
// (riferimento tenuto per tutta la vita dello script: un dict senza riferimenti può sparire)
const STATE = new Dict("gp_engstate");
function savestate() {
	const s = {
		glob: { root: glob.root, scale: glob.scale, mask: glob.mask.slice() },
		harm: Object.assign({}, harm),
		tracks: tracks.map(tr => ({ p: Object.assign({}, tr.p), slots: tr.slots.flatMap(sl => [sl.d, sl.a]), reg: tr.reg, seq: tr.seq.slice() }))
	};
	STATE.set("json", JSON.stringify(s));
}
function loadstate() {
	const j = STATE.get("json");
	if (!j) return;
	const s = JSON.parse(String(j));
	if (s.glob) {
		glob.root = clamp(Math.round(s.glob.root) || 0, 0, 11);
		glob.scale = clamp(Math.round(s.glob.scale) || 0, 0, CUSTOM);
		if (Array.isArray(s.glob.mask) && s.glob.mask.length === 12) glob.mask = s.glob.mask.map(v => (v ? 1 : 0));
	}
	for (const n in HLIM) harm[n] = s.harm && isFinite(s.harm[n]) ? clamp(Math.round(s.harm[n]), 0, HLIM[n]) : HDEF[n];
	hbar = -1; hpend = -1;
	(s.tracks || []).forEach((st, i) => {
		const tr = tracks[i];
		if (!tr || !st) return;
		for (const name of PARAMS)
			if (st.p && st.p[name] === undefined && LATER.includes(name)) tr.p[name] = DEFAULT[name];   // preset salvato prima di phasing o insiemi
			else if (st.p && st.p[name] !== undefined) tr.p[name] = clamp(Math.round(st.p[name]), LIMITS[name][0], LIMITS[name][1]);
		const nd = dests(i).length;
		tr.slots.forEach((sl, k) => {
			const d = st.slots ? +st.slots[2 * k] : 0, a = st.slots ? +st.slots[2 * k + 1] : 0;
			sl.d = clamp(Math.round(d) || 0, 0, nd - 1);
			sl.a = clamp(Math.round(a) || 0, -100, 100);
		});
		if (st.reg !== undefined) tr.reg = Math.round(st.reg) & 0xFFFF;
		if (Array.isArray(st.seq) && st.seq.length === NSEQ) tr.seq = st.seq.map(v => clamp(+v || 0, 0, 1));
		tr.hist = []; tr.last = []; tr.cyc = -1; tr.flips = 0;
		if (tr.p.sets) tr.arpN = null;
	});
	// file modificato a mano: una copia di se stessa o di un'altra copia torna una traccia normale
	tracks.forEach((tr, i) => { if (tr.p.phase && !validSource(i, tr.p.src)) tr.p.phase = 0; });
	dump();
}

// New (gp_preset.js): tutte le tracce vuote ai valori iniziali, matrice vuota, melodia nuova, tonica C e
// scala cromatica; il motore della voce resta quello già scelto nel pannello Sound (lo rimette gp_preset.js)
function newstate() {
	tracks = tracks.map((tr, i) => {
		const n = newTrack(i);
		n.eng = tr.eng;
		if (tr.dlab) n.dlab = tr.dlab;
		if (tr.fxlab) n.fxlab = tr.fxlab;
		return n;
	});
	glob.root = 0; glob.scale = 0; glob.mask = new Array(12).fill(1);
	harm = Object.assign({}, HDEF); hbar = -1; hpend = -1;
	tick = 0;
	dump();
}

function dump() {
	for (let i = 0; i < NT; i++) dumpTrack(i);
	outlet(1, "g", "root", "set", glob.root);
	sendKeys();
	sendHarm();
	for (let i = 0; i < NT; i++) sendVoiceMods(i);
	outlet(1, "sel", selected);
	dumpDetail();
}
