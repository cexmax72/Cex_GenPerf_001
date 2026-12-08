// gp_sounds_def.js - Cex_GenPerf_001
// Tabella unica dei motori sonori delle tracce 1-6 (synth, kick, snare, hihat), usata da:
//   other/genera_patch.js   -> Param dei gen~ (code/gp_<voce>.genexpr), pannello Sound, tabella del motore
//   other/genera_schema_roto.js e la tabella dei motori nel README
//
// Ogni motore: id (prefisso dei Param nel gen~), label (menu Engine), params (al massimo 14, in ordine
// di manopola). Ogni parametro: [nome, etichetta, min, max, iniziale, unità, scala, hint]
//   unità (live.dial): 1 float, 0 intero, 2 ms, 3 Hz, 5 %, 7 semitoni, oppure un array = enum
//   scala della matrice di modulazione (amount 100 % e mod 1):
//     lin  = + tutta l'escursione       oct = x 2^3 (tempi, frequenze, rapporti)
//     st   = +-24 semitoni              int = come lin, arrotondato (enum, interi)
'use strict';

const ENV = [   // glide e inviluppo d'ampiezza dei synth (ultime 5 manopole di ogni motore synth)
	['glide', 'Glide', 0, 1000, 0, 2, 'oct', 'Glide: time to slide to the next note (ms, 0 = off)'],
	['att', 'Attack', 0.5, 2000, 2, 2, 'oct', 'Amp envelope attack (ms)'],
	['dec', 'Decay', 5, 5000, 300, 2, 'oct', 'Amp (and filter) envelope decay (ms)'],
	['sus', 'Sustain', 0, 1, 0.6, 1, 'lin', 'Amp envelope sustain level while the gate is open'],
	['rel', 'Release', 5, 5000, 200, 2, 'oct', 'Amp envelope release after the gate (ms)']
];

const SOUNDS = {
	synth: {
		voice: 'gp_synth', tracks: [1, 2, 3], defaults: [0, 3, 2],
		engines: [
			{ id: 'va', label: 'VA', params: [
				['shape', 'Shape', 0, 1, 0, 1, 'lin', 'Oscillator shape: 0 saw, 0.5 square, 1 triangle'],
				['detune', 'Detune', 0, 50, 8, 1, 'lin', 'Detune of the second oscillator (cents)'],
				['sub', 'Sub', 0, 1, 0.3, 1, 'lin', 'Square sub oscillator one octave below'],
				['noise', 'Noise', 0, 1, 0, 1, 'lin', 'White noise level'],
				['cut', 'Cutoff', 30, 16000, 1200, 3, 'oct', 'Filter cutoff (Hz)'],
				['reso', 'Reso', 0, 1, 0.3, 1, 'lin', 'Filter resonance'],
				['mode', 'Mode', 0, 2, 0, ['LP', 'BP', 'HP'], 'int', 'Filter mode: low-pass, band-pass, high-pass'],
				['fenv', 'F.Env', -1, 1, 0.3, 1, 'lin', 'Envelope to cutoff: -1..1 = -5..+5 octaves'],
				['drive', 'Drive', 1, 10, 1.5, 1, 'lin', 'Drive: tanh saturation after the filter']
			].concat(ENV) },
			{ id: 'fm', label: 'FM', params: [
				['algo', 'Algo', 1, 8, 1, ['1', '2', '3', '4', '5', '6', '7', '8'], 'int',
					'Algorithm: 1 stack 4>3>2>1 · 2 (4+3)>2>1 · 3 4>3>1 + 2>1 · 4 two pairs · 5 4 > 1,2,3 · 6 4>3 + 1,2 · 7 2>1 + 3,4 · 8 additive'],
				['r1', 'Ratio 1', 0.25, 16, 1, 1, 'oct', 'Frequency ratio of operator 1'],
				['r2', 'Ratio 2', 0.25, 16, 2, 1, 'oct', 'Frequency ratio of operator 2'],
				['r3', 'Ratio 3', 0.25, 16, 1, 1, 'oct', 'Frequency ratio of operator 3'],
				['r4', 'Ratio 4', 0.25, 16, 3, 1, 'oct', 'Frequency ratio of operator 4 (with feedback)'],
				['index', 'Index', 0, 10, 2, 1, 'lin', 'Modulation index (brightness)'],
				['ienv', 'I.Env', 0, 1, 0.6, 1, 'lin', 'How much the index follows its envelope (0 = static)'],
				['idec', 'I.Decay', 5, 5000, 250, 2, 'oct', 'Decay of the index envelope (ms)'],
				['fb', 'Feedback', 0, 1, 0, 1, 'lin', 'Feedback of operator 4']
			].concat(ENV) },
			{ id: 'pl', label: 'Pluck', params: [
				['excite', 'Excite', 0, 1, 0.3, 1, 'lin', 'Excitation: 0 noise burst, 1 sharp pick'],
				['color', 'Color', 200, 16000, 6000, 3, 'oct', 'Low-pass of the excitation (Hz)'],
				['damp', 'Damping', 0, 1, 0.4, 1, 'lin', 'High-frequency damping in the string'],
				['ring', 'Ring', 50, 10000, 1500, 2, 'oct', 'String decay time (ms)'],
				['pos', 'Position', 0, 0.5, 0.12, 1, 'lin', 'Pluck position along the string'],
				['detune', 'Detune', 0, 30, 0, 1, 'lin', 'Second string detune (cents): chorus, 0 = unison']
			].concat(ENV.map(p => p[0] === 'sus' ? ['sus', 'Sustain', 0, 1, 1, 1, 'lin', p[7]] : p)) },
			{ id: 'mc', label: 'Macro', params: [
				['model', 'Model', 0, 4, 0, ['saw', 'fold', 'vowel', 'fm2', 'sync'], 'int',
					'Model: supersaw, wavefolder, vowel formants, 2-op FM, hard sync'],
				['timbre', 'Timbre', 0, 1, 0.5, 1, 'lin', 'Timbre: saw = side voices, fold = fold amount, vowel = a-e-i-o-u, fm2 = index, sync = slave pitch'],
				['harm', 'Harmonics', 0, 1, 0.3, 1, 'lin', 'Harmonics: saw = spread, fold = asymmetry, vowel = formant shift, fm2 = ratio, sync = master level'],
				['morph', 'Morph', 0, 1, 0.3, 1, 'lin', 'Morph: saw = sub, fold = sine/triangle, vowel = resonance, fm2 = feedback, sync = saw/square'],
				['cut', 'Cutoff', 30, 16000, 8000, 3, 'oct', 'Low-pass cutoff (Hz)'],
				['reso', 'Reso', 0, 1, 0.1, 1, 'lin', 'Low-pass resonance']
			].concat(ENV) },
			// FM6: routing dei 28 algoritmi dal PreenFM2 (Xavier Hosxe, GPL v3); niente glide (14 manopole)
			{ id: 'f6', label: 'FM6', params: [
				['algo', 'Algo', 1, 28, 1, 0, 'int',
					'Algorithm 1-28 (PreenFM2 routing): 1-2 three operators, 3-6 four, 7-28 six; low numbers = deep stacks, 27 = additive'],
				['r1', 'Ratio 1', 0.25, 16, 1, 1, 'oct', 'Frequency ratio of operator 1'],
				['r2', 'Ratio 2', 0.25, 16, 2, 1, 'oct', 'Frequency ratio of operator 2'],
				['r3', 'Ratio 3', 0.25, 16, 1, 1, 'oct', 'Frequency ratio of operator 3'],
				['r4', 'Ratio 4', 0.25, 16, 3, 1, 'oct', 'Frequency ratio of operator 4'],
				['r5', 'Ratio 5', 0.25, 16, 1, 1, 'oct', 'Frequency ratio of operator 5'],
				['r6', 'Ratio 6', 0.25, 16, 4, 1, 'oct', 'Frequency ratio of operator 6'],
				['index', 'Index', 0, 10, 2, 1, 'lin', 'Modulation index (brightness) of all modulators'],
				['idec', 'I.Decay', 5, 20000, 600, 2, 'oct', 'Decay of the index envelope (ms): long = static timbre'],
				['fb', 'Feedback', 0, 1, 0, 1, 'lin', 'Feedback of the top operator (3, 4 or 6, by algorithm)'],
				['att', 'Attack', 0.5, 2000, 2, 2, 'oct', 'Amp envelope attack (ms)'],
				['dec', 'Decay', 5, 5000, 300, 2, 'oct', 'Amp envelope decay (ms)'],
				['sus', 'Sustain', 0, 1, 0.6, 1, 'lin', 'Amp envelope sustain level while the gate is open'],
				['rel', 'Release', 5, 5000, 200, 2, 'oct', 'Amp envelope release after the gate (ms)']
			] }
		]
	},
	kick: {
		voice: 'gp_kick', tracks: [4], defaults: [0],
		engines: [
			{ id: 'k8', label: '808', params: [
				['tune', 'Tune', -24, 24, 0, 7, 'st', 'Kick pitch in semitones (C3 = 50 Hz)'],
				['decay', 'Decay', 30, 3000, 400, 2, 'oct', 'Amplitude decay (ms)'],
				['punch', 'Punch', 1, 8, 3, 1, 'lin', 'Pitch at the attack, as a multiple of the base pitch'],
				['ptime', 'P.Time', 2, 300, 40, 2, 'oct', 'Pitch drop time (ms)'],
				['click', 'Click', 0, 1, 0.1, 1, 'lin', 'Short noise click at the attack'],
				['tone', 'Tone', 100, 12000, 4000, 3, 'oct', 'Low-pass tone (Hz)'],
				['drive', 'Drive', 1, 10, 1.5, 1, 'lin', 'Drive: tanh saturation']
			] },
			{ id: 'k9', label: '909', params: [
				['tune', 'Tune', -24, 24, 2, 7, 'st', 'Kick pitch in semitones (C3 = 50 Hz)'],
				['decay', 'Decay', 30, 2000, 250, 2, 'oct', 'Amplitude decay (ms)'],
				['punch', 'Punch', 1, 8, 4, 1, 'lin', 'Pitch at the attack, as a multiple of the base pitch'],
				['ptime', 'P.Time', 2, 300, 25, 2, 'oct', 'Pitch drop time (ms)'],
				['noise', 'Noise', 0, 1, 0.4, 1, 'lin', 'Noise attack level'],
				['ndec', 'N.Decay', 2, 200, 15, 2, 'oct', 'Noise attack decay (ms)'],
				['ntone', 'N.Tone', 300, 12000, 3000, 3, 'oct', 'Noise attack band-pass frequency (Hz)'],
				['tone', 'Tone', 100, 12000, 6000, 3, 'oct', 'Low-pass tone (Hz)'],
				['drive', 'Drive', 1, 10, 2.5, 1, 'lin', 'Drive: tanh saturation']
			] },
			{ id: 'kf', label: 'FM', params: [
				['tune', 'Tune', -24, 24, 0, 7, 'st', 'Kick pitch in semitones (C3 = 50 Hz)'],
				['decay', 'Decay', 30, 3000, 350, 2, 'oct', 'Amplitude decay (ms)'],
				['ratio', 'Ratio', 0.5, 8, 1.5, 1, 'oct', 'Modulator ratio'],
				['index', 'Index', 0, 10, 3, 1, 'lin', 'Modulation index'],
				['idec', 'I.Decay', 2, 1000, 60, 2, 'oct', 'Index decay (ms)'],
				['punch', 'Punch', 1, 8, 2.5, 1, 'lin', 'Pitch at the attack, as a multiple of the base pitch'],
				['ptime', 'P.Time', 2, 300, 30, 2, 'oct', 'Pitch drop time (ms)'],
				['fb', 'Feedback', 0, 1, 0.1, 1, 'lin', 'Modulator feedback'],
				['drive', 'Drive', 1, 10, 1.5, 1, 'lin', 'Drive: tanh saturation']
			] }
		]
	},
	snare: {
		voice: 'gp_snare', tracks: [5], defaults: [0],
		engines: [
			{ id: 's8', label: '808', params: [
				['tune', 'Tune', -24, 24, 0, 7, 'st', 'Pitch of the tones in semitones (C3 = 180 Hz)'],
				['ratio', 'Ratio', 1, 3, 1.6, 1, 'lin', 'Pitch ratio of the second tone'],
				['tdec', 'T.Decay', 10, 1000, 120, 2, 'oct', 'Tone decay (ms)'],
				['ndec', 'N.Decay', 10, 1500, 180, 2, 'oct', 'Noise decay (ms)'],
				['mix', 'Mix', 0, 1, 0.5, 1, 'lin', 'Mix: 0 = tones only, 1 = noise only'],
				['color', 'Color', 300, 10000, 1800, 3, 'oct', 'High-pass cutoff of the noise (Hz)'],
				['snap', 'Snap', 0, 1, 0.3, 1, 'lin', 'Very short noise burst at the attack'],
				['drive', 'Drive', 1, 10, 1.2, 1, 'lin', 'Drive: tanh saturation']
			] },
			{ id: 's9', label: '909', params: [
				['tune', 'Tune', -24, 24, 2, 7, 'st', 'Pitch of the tone in semitones (C3 = 180 Hz)'],
				['tdec', 'T.Decay', 10, 1000, 90, 2, 'oct', 'Tone decay (ms)'],
				['punch', 'Punch', 1, 4, 1.8, 1, 'lin', 'Pitch at the attack, as a multiple of the base pitch'],
				['ptime', 'P.Time', 2, 200, 20, 2, 'oct', 'Pitch drop time (ms)'],
				['ndec', 'N.Decay', 10, 1500, 220, 2, 'oct', 'Noise decay (ms)'],
				['ntone', 'N.Tone', 1000, 12000, 5000, 3, 'oct', 'Noise band-pass frequency (Hz)'],
				['nq', 'N.Q', 0.5, 10, 0.8, 1, 'oct', 'Noise band-pass width (Q)'],
				['mix', 'Mix', 0, 1, 0.6, 1, 'lin', 'Mix: 0 = tone only, 1 = noise only'],
				['snap', 'Snap', 0, 1, 0.5, 1, 'lin', 'Very short noise burst at the attack']
			] },
			{ id: 'sc', label: 'Clap', params: [
				['tone', 'Tone', 500, 6000, 1200, 3, 'oct', 'Band-pass frequency of the clap (Hz)'],
				['q', 'Q', 0.5, 10, 1.5, 1, 'oct', 'Band-pass width (Q)'],
				['spread', 'Spread', 3, 40, 10, 2, 'oct', 'Time between the hand claps (ms)'],
				['bursts', 'Bursts', 1, 6, 4, 0, 'int', 'Number of hand claps'],
				['bdec', 'B.Decay', 1, 30, 6, 2, 'oct', 'Decay of each clap (ms)'],
				['decay', 'Decay', 30, 2000, 250, 2, 'oct', 'Decay of the tail (ms)'],
				['mix', 'Mix', 0, 1, 0.5, 1, 'lin', 'Mix: 0 = claps only, 1 = tail only'],
				['drive', 'Drive', 1, 10, 1.5, 1, 'lin', 'Drive: tanh saturation']
			] }
		]
	},
	hat: {
		voice: 'gp_hat', tracks: [6], defaults: [0],
		engines: [
			{ id: 'h8', label: '808', params: [
				['tone', 'Tone', 2000, 10000, 6000, 3, 'oct', 'High-pass cutoff and pitch of the metal squares (Hz)'],
				['decay', 'Decay', 10, 1500, 60, 2, 'oct', 'Decay (ms): short = closed, long = open'],
				['reso', 'Reso', 0, 0.95, 0.3, 1, 'lin', 'Resonance of the high-pass filter'],
				['metal', 'Metal', 0, 1, 0.5, 1, 'lin', 'Metal: 0 = noise, 1 = six 808-style square waves'],
				['spread', 'Spread', 0.5, 2, 1, 1, 'lin', 'Spread of the square frequencies'],
				['att', 'Attack', 0, 30, 0, 2, 'lin', 'Attack (ms)'],
				['drive', 'Drive', 1, 10, 1, 1, 'lin', 'Drive: tanh saturation']
			] },
			{ id: 'hn', label: 'Noise', params: [
				['freq', 'Freq', 2000, 10000, 7000, 3, 'oct', 'Band-pass frequency (Hz)'],
				['q', 'Q', 0.5, 10, 1, 1, 'oct', 'Band-pass width (Q)'],
				['decay', 'Decay', 10, 1500, 80, 2, 'oct', 'Decay (ms): short = closed, long = open'],
				['hp', 'HP', 2000, 10000, 4000, 3, 'oct', 'High-pass cutoff (Hz)'],
				['att', 'Attack', 0, 30, 0, 2, 'lin', 'Attack (ms)'],
				['shape', 'Shape', 0.5, 4, 1, 1, 'lin', 'Decay curve: low = longer tail, high = tighter'],
				['drive', 'Drive', 1, 10, 1, 1, 'lin', 'Drive: tanh saturation']
			] },
			{ id: 'hf', label: 'FM', params: [
				['tone', 'Tone', 2000, 10000, 4000, 3, 'oct', 'Carrier frequency (Hz)'],
				['ratio', 'Ratio', 0.5, 4, 1.41, 1, 'oct', 'Modulator ratio (inharmonic = metallic)'],
				['index', 'Index', 0, 10, 5, 1, 'lin', 'Modulation index'],
				['fb', 'Feedback', 0, 1, 0.4, 1, 'lin', 'Modulator feedback'],
				['decay', 'Decay', 10, 3000, 120, 2, 'oct', 'Decay (ms): long = cymbal'],
				['hp', 'HP', 2000, 10000, 5000, 3, 'oct', 'High-pass cutoff (Hz)'],
				['att', 'Attack', 0, 30, 0, 2, 'lin', 'Attack (ms)']
			] }
		]
	}
};

// tipo di voce di ogni traccia 1-8
const KIND = ['synth', 'synth', 'synth', 'kick', 'snare', 'hat', 'smp', 'smp'];

module.exports = { SOUNDS, KIND };
