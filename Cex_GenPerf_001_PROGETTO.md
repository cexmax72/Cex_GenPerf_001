# Cex_GenPerf_001

Progetto Max 9, creato il 05/12/2026.

## Idea

Un sistema generativo per la performance. Il primo modulo è un **sequencer generativo a 8 tracce**. Ogni traccia produce tre segnali, come una coppia CV/gate più un terzo CV:

- **pitch** (nota)
- **gate** (velocity + durata)
- **mod** (0..1)

Le 8 tracce pilotano voci sintetiche (synth e drum) e drum sampler.

## Come aprirlo

Fai doppio clic su `Cex_GenPerf_001.maxproj`, oppure in Max usa *File → Open*.
La patch principale `patchers/Cex_GenPerf_001.maxpat` si apre in **presentation mode** (il pannello di controllo). Con Ctrl+Alt+E passi alla vista di patching.

Per suonare:

1. accendi l'audio (ezdac~);
2. attiva **Play**;
3. regola BPM, Root e Scale;
4. clicca una traccia nella panoramica (M = mute, S = solo, R = rimescola) e modificala con le manopole del pannello di dettaglio.

## Architettura

```
metro (1/16) ──► [v8 gp_engine.js] ──► route 1..8 ──► voce N  ──► *~ ──► master ──► ezdac~
                    ▲          │                  └──► gp.cv~ N  (send~ N_gpcv_pitch/gate/mod + dac~ sulle uscite scelte)
                    │          └──► outlet UI ──► [v8ui gp_overview.js]  (panoramica, clic → sel/mute/rnd)
                    │                         ├──► [v8ui gp_ring.js]      (dettaglio traccia selezionata)
     live.dial / live.tab ◄──── route d g ◄──┘
     (prepend ps <param>) ─────► motore
```

### Interfaccia: `code/gp_overview.js`, `code/gp_ring.js`

Il motore manda all'interfaccia:

| Messaggio | Contenuto |
|---|---|
| `<t> <param> set <v>` | valori di ogni traccia |
| `d <param> set <v>` | valori della traccia selezionata |
| `d m<k>d clear` · `append <nome>` · `set <i>` | voci e valore dei menu di destinazione del pannello Modulation |
| `g keys <root> <12 × 0/1>` | note accese della scala, verso la tastiera `gp_keys.js` |
| `sel <t>` | traccia selezionata |
| `play <pos×8> <hit×8>` | playhead e colpi, a ogni passo |

Le manopole del dettaglio mandano `ps <param> <v>` (parametro della traccia selezionata). La panoramica manda:

- `sel <t>` per selezionare una traccia;
- `p <t> mute <0/1>` per il mute;
- `p <t> solo <0/1>` per il solo;
- `rnd <t>` per rimescolare.

`gp_ring.js` è usato da due v8ui: il cerchio di dettaglio (vista `ring`, predefinita) e l'anteprima della modulazione sopra la matrice (vista `mod`, impostata da `loadbang` → `view mod`). Entrambe ricevono i messaggi del motore e disegnano solo la propria parte.

**Layout a moduli (layout B)** in genera_patch.js: sotto la panoramica (v8ui a [10, 76, 1130, 264]) tre moduli affiancati a `MOD_Y = 362`, alti `MOD_H = 268` e larghi `MOD_W = 450`, che corrispondono alle pagine del Roto-Control:

| Modulo | x | Contenuto |
|---|---|---|
| Rhythm · melody | `RX = 10` | cerchio (v8ui 210 × 232), manopole del ritmo e della melodia 4 per riga a passi di 54 px, tastiera della scala |
| Sound | `SX = 470` | tab del motore e manopole 7 per riga (pannello Sound), oppure il pannello del sampler A / B |
| Modulation | `MX = 930` | tab e rate della sorgente, anteprima della modulazione (v8ui 434 × 64), 5 slot della matrice a passi di 26 px |

Lo sfondo dei moduli è un `panel` (`Patcher.panel(rect, pres)`, `background 1`); `Patcher.name(id, varname)` dà un varname a una box già creata. Volumi a x 1146, menu CV a 1252 + k·46.

Le costanti dei colori e la funzione `isHit` sono duplicate nei due script v8ui e in `gp_engine.js`: vanno modificate insieme.

### Motore: `code/gp_engine.js`

Gira nell'oggetto [v8] di Max 9. Per ogni traccia:

| Parametro | Range | Funzione |
|---|---|---|
| len | 1–32 | lunghezza del pattern; lunghezze diverse fra le tracce danno polimetria |
| hits | 0–32 | colpi del ritmo euclideo |
| rot | 0–31 | rotazione del pattern |
| prob | 0–100 | probabilità % che un colpo suoni |
| div | 1–16 | divisore del clock (1 = 1/16, 2 = 1/8, 4 = 1/4…) |
| gate | 1–100 | durata del gate in % del passo |
| loop | 2–16 | lunghezza in bit del registro "Turing machine" che genera la melodia |
| lock | 0–100 | 100 = la melodia si ripete in loop; valori più bassi la fanno mutare; 0 = casuale |
| oct | 0–9 | ottava base |
| range | 0–24 | ampiezza melodica in gradi di scala (0 = nota fissa, adatto ai drum) |
| chord | 1–4 | note per colpo, impilate per terze della scala (gradi +2, +4, +6) sopra la nota della melodia; solo le tracce `POLY` (la 3), che ricevono `N notes n1 … n4` dopo `N note n1`. Con range 0 l'accordo sale per gli intervalli della scala dalla nota fissa |
| sets | 0/1 | accordo delle tracce `POLY`: 0 terze della scala, 1 insieme di note (sotto, **Armonia**). Sulle altre tracce torna a 0; se `chord` è 1 passa a 4 |
| arp | 0–6 | arpeggiatore delle tracce `POLY`: 0 off, 1 up, 2 down, 3 up/down, 4 random, 5 up su 2 ottave, 6 up/down su 2 ottave. `arpNotes(tr, v, range)` costruisce le note dell'accordo (`noteFor` con add 2c, per 1 o 2 ottave, senza doppioni, ordinate) a ogni giro, con un nuovo valore del registro Turing; a ogni colpo esce una nota (`tr.arpN[tr.arpI++]`) con `note` invece di `notes`. Cambiare `arp` o `chord` azzera il giro (`tr.arpN = null`) |
| mod | 0–5 | sorgente del terzo CV: 0 S&H sui colpi, 1 random lento, 2 LFO triangolare, 3 rampa sul pattern, 4 inviluppo, 5 steps (`tr.seq`, 16 valori 0–1, `seqIndex(tr) = floor(step·16/rate) % 16`) |
| rate | 1–64 | velocità della sorgente mod, in passi. Dal pannello si sceglie fra valori a tempo (messaggio `ratei` 0–11): 1/16, 1/8, 3/16, 1/4, 3/8, 1/2, 3/4, 1/1, 3/2, 2/1, 3/1, 4/1 = 1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64 passi |
| m1d … m5d | 0–n | destinazione degli slot della matrice di modulazione (indice in `dests(t)`: none, parametri della voce, Seq prob / gate / range) |
| m1a … m5a | -100–100 | amount degli slot, in % |
| mute | 0/1 | silenzia la traccia |
| solo | 0/1 | se almeno una traccia è in solo, suonano solo le tracce in solo (anche più di una); il mute ha la precedenza |
| phase, src | 0/1, 1–8 | phasing: la traccia copia `src`. `setPhase()` parte dall'unisono; `nearSource()` salta le tracce non valide (se stessa, le copie); una traccia seguita non può diventare copia |
| every, slip, offs | 1–16, -4–4, 0–31 | ogni `every` giri `offs = mod(offs + slip, len dell'originale)` (`slide()`) |
| hold, stay | 0/1 | sfasamento fermo; fermo da solo al ritorno a 0 |

**Armonia.** `SETS` = 24 insiemi in semitoni (i preset salvano l'indice: aggiungere solo in fondo; stessa tabella in `gp_harmony.js`, `NSETS` in `gp_launchpad.js`). Stato globale `harm`: home, away (indici), where (0 Home, 1 Away), hb, ab (battute, 0 = a mano), open, flip, fit; messaggi `h <param> <v>`, `h toggle` e `h twin 1`. `TWINS` = coppie con lo stesso vettore di intervalli ma non trasportate né capovolte l'una dell'altra (Amiot, *Music Through Fourier Space*, p. 45); è anche in `gp_launchpad.js`. Con `chord` al massimo suona tutto l'insieme, anche di cinque note. `newSet(tr)` fissa insieme e opzioni nell'evento (`ev.st`, null = terze), così le copie in phasing rileggono lo stesso accordo; `tr.flips` conta gli accordi per lo specchio. `chordNotes()` costruisce le note, anche per l'arpeggio; la nota della melodia resta sempre com'è e con fit `toScale()` evita le classi già usate. `harmBar()` a inizio battuta (16 tick) applica il cambio in attesa (`hpend`) o quello automatico (`hbar`). Clock fermo = nessun `bang` da 3 passi (almeno 400 ms): il cambio è immediato. Uscite: `h <param> set <v>`, `hleft`, `hpend`, `hchord <t> <note>`.

**Phasing.** In `bang()` le tracce normali (`stepOwn`) vanno prima, le copie (`stepPhase`) dopo, sullo stesso tick dell'originale. Ogni traccia normale scrive l'evento del passo (colpo, valore del registro, range, accordo o nota dell'arpeggio, ottava, accento) in `tr.hist` (anello di 64 passi) e in `tr.last` (ultimo evento per posizione). La copia legge `len - offs` passi indietro con `past()`: se l'evento manca (dopo reset o recall) usa `last`, altrimenti il pattern. Una traccia seguita genera anche in mute. `ps resync 1` = offs 0. `tr.cyc` = -1 significa "conta dal prossimo giro". Uscita `phnext <n>`: giri al prossimo slittamento della traccia selezionata, 0 = fermo. Nei preset senza questi parametri valgono i `DEFAULT`. `gp_phase.js` mostra e nasconde i controlli sovrapposti per varname (`src every slip offs hold resync stay phnext` al posto di `len hits rot div range loop lock chord arp`).

Parametri globali e comandi:

- **Root** (0–11) e **Scale**: 0 cromatica, 1 maggiore, 2 minore, 3 dorica, 4 frigia, 5 penta maggiore, 6 penta minore, 7 minore armonica, 8 esatonale, 9 custom. La scala vera è `glob.mask`, 12 note accese o spente (C = 0): un preset la riempie partendo da Root, `g key <pc>` dalla tastiera accende o spegne una nota (la scala diventa custom se non corrisponde più a un preset), cambiando Root una scala custom viene trasportata.
- **Valori di partenza**: `DEFAULT` unico per tutte le tracce (len 16, hits 0, rot 0, prob 100, div 1, gate 50, loop 8, lock 0, oct 4, range 0, chord 1, arp 0, mod 0 S&H, rate 16 = 1/1, slot vuoti); Root C, scala cromatica.
- **Steps**: `modseq <k> <v>` (dall'anteprima `gp_ring.js` in vista mod: clic e trascinamento sulle 16 barre) cambia un passo della traccia selezionata; `sendSeq()` manda `seq v1 … v16` alla UI (anche in `dumpDetail`), e a ogni passo `seqpos <i>` se la traccia selezionata usa steps. `tr.seq` è nei preset (`savestate`/`loadstate`).
- **rnd N** rimescola ritmo e melodia della traccia N.
- **reset** riporta tutte le tracce al passo 0.
- **dlabels N A B C D**: nomi delle manopole del sampler N nella modalità corrente (mandati da `gp_smp.js` con `dests`, via `prepend dlabels N`); il motore li usa al posto di Knob A–D nei menu della matrice e li rimanda se la traccia è selezionata.

I messaggi in uscita dal motore hanno la forma `N note 48`, `N gate 1 75` (velocity e durata in ms), `N mod 0.42` e `N m_decay 0.8` (matrice: amount sommati per ogni parametro della voce, mandati quando cambia uno slot e al `dump`). Le destinazioni Seq prob / gate / range sono applicate dal motore stesso a ogni passo, con la mod del passo precedente. L'accento cade sui passi 0, 4, 8… di ogni pattern.

### Controller Launchpad Mini MK3: `code/gp_launchpad.js`

Il Launchpad usa la seconda interfaccia USB (`MIDIIN2/MIDIOUT2 (LPMiniMK3 MIDI)`) in modalità Programmer, attivata all'apertura della patch. Il pulsante **init** nel pannello lo riattiva se lo ricolleghi. I LED usano gli stessi colori RGB del pannello e vengono aggiornati solo quando cambiano. Lo schema illustrato della mappatura, con le istruzioni d'uso, è nel README (`media/launchpad_mappatura.svg`, generato da `other/genera_schema_launchpad.js`).

| Zona | Vista Pattern | Vista Edit |
|---|---|---|
| Griglia 8×8 | una riga per traccia (1 in alto): 8 passi della pagina corrente, colore pieno = colpo, bianco = playhead. Pad = seleziona la traccia | traccia selezionata: una riga per parametro con 8 valori a barra (passi, colpi, rotazione, probabilità, divisore, ottava, ampiezza, lock). Pad = imposta il valore |
| Colonna destra | seleziona la traccia (bianco); doppio tocco = apre Edit; con **Mute** tenuto = mute (rosso), con **Solo** tenuto = solo (ambra) | uguale |
| Riga in alto | Play · Reset (con Solo tenuto: toglie i solo) · Pattern · Edit · Solo · ◄ · ► (pagine di 8 passi) · Mute | come a sinistra, ma ◄ ► cambiano traccia |
| Logo | colore della traccia selezionata | colore della traccia selezionata |

Dettagli tecnici, dal Programmer's Reference Manual di Novation:

| Cosa | Messaggio |
|---|---|
| modalità Programmer | `F0 00 20 29 02 0D 0E 01 F7` (alla chiusura `... 0E 00 F7`, modalità Live) |
| LED RGB | `F0 00 20 29 02 0D 03 (03 <indice> <r> <g> <b>)… F7` con valori 0–127 |
| pad della griglia | Note On 11–88 (riga 1 in basso, velocity 0 al rilascio) |
| colonna destra | CC 19–89 |
| riga in alto | CC 91–98 |
| logo | indice 99 |

Vista **Harmony** (`view = "harm"`, tasto Pattern premuto due volte): righe 1–3 Home set, 4–6 Away set, 7 opzioni e thirds / sets, 8 Home / Away (`harmColor()`, `harmPad()`).

Vista **Phase** (`view = "phase"`, tasto Edit premuto due volte): riga 1 source, 2 every, 3 slip, 4–7 offset, 8 Hold, Resync e Stop at 0 (`phaseColor()`, `phasePad()`).

`other/genera_schema_launchpad.js` esegue `gp_launchpad.js` con un finto Launchpad, disegna le quattro viste e controlla che ogni pad attivo abbia una scritta (`--check` = solo controllo).

`gp_launchpad.js` ha due inlet: 0 riceve i messaggi del motore più `transport` e `init`, 1 i byte di `[midiin]`. Ha tre outlet: 0 i byte verso `[midiout]`, 1 i messaggi verso il motore, 2 `transport` verso il toggle Play.

### Controller Roto-Control: `code/gp_roto.js`

MIDI mode, CC a 7 bit. Il setup (`data/roto_setup.json`, generato da `other/genera_roto_setup.js`, importato con ROTO-SETUP > File > Import) usa i 4 banchi di controlli del Roto-Control (1-8 … 25-32, scelti con le frecce < >) come le 4 pagine: in ogni banco manopole 1–8 = CC 70–77 e pulsanti 1–8 = CC 80–87, sul canale 16 − pagina (16, 15, 14, 13). `channel` è il canale del banco 1, `knobcc` e `btncc` i CC (numeri della riga Roto-Control). Porte `midiin`/`midiout @name Roto-Control`. Il setup MIDI di fabbrica ha solo la manopola 1 (CC 0, canale 1); i nomi sul display del setup dicono la funzione per pagina (Steps…, Snd 1…, Amt 1…), i pulsanti sono Trk 1–8 in ogni banco. Il setup precedente a un banco è in `data/roto_setup_originale.json`. Schema: `media/roto_mappatura.svg`, generato da `other/genera_schema_roto.js` (sampler: una riga per modalità). Il display in modo MIDI non accetta nomi via MIDI (niente SysEx): `labels()` in gp_roto.js manda a ogni tick, se cambia, `set <k nome> · …` (outlet 2) al commento della riga Roto-Control [610, 698, 780, 20], con `_parameter_shortname` dei controlli di `knobNames(page)` e `ALIAS` per mod, ratei, loop, lock, chord.

- Pagina: `chanPage(c)` = (channel − 1 − c) mod 16 se < 4. Il primo CC di un banco (manopola o pulsante) imposta `page` e il live.tab `rotopage` (solo indicatore: la pagina la sceglie il Roto-Control).
- `knobNames(p)` dà i `varname` dei controlli della patch sulle 8 manopole per pagina e traccia: 0 rhythm = len hits rot prob div gate oct range; 1 sound 1 = `snd<t>_<e>_1..8` (e = valore di `snd<t>_engine`) o `s<t>_A..D, s<t>_tune`; 2 sound 2 = `snd<t>_<e>_9..14`, loop, lock (chord sulle tracce `POLY`, cioè le synth 1–3); 3 mod = m1a..m5a, mod, ratei, vol<t>.
- Lettura: `patcher.getnamed()`, `getvalueof()`; intervallo, curva e tipo da `_parameter_range`, `_parameter_exponent`, `_parameter_type` (enum = indice), normalizzati 0..127. Un `Task` ogni 40 ms manda i CC cambiati di tutte e 4 le pagine, ognuna sul suo canale (`sentK[p][k]`, `touched[p][k]`), (echo bloccato per 300 ms sulla manopola appena girata) e i LED dei pulsanti in tutti i banchi (127 sulla traccia selezionata).
- Scrittura: CC della manopola -> `setvalueof()` sul controllo, che lo manda al motore come l'interfaccia; CC del pulsante > 0 -> `sel <t>` al motore.
- Inlet 0: messaggi del motore (usa `sel`), `page`, `channel`, `knobcc`, `btncc`, `release` (closebang: spegne i LED). Inlet 1: byte di `[midiin]`. Outlet 0: byte verso `[midiout]`; 1: messaggi verso il motore.

### Preset: `code/gp_preset.js`

`v8ui` nella barra in alto ([455, 8, 445, 30]): pulsante Store e 16 slot disegnati con mgraphics. Clic = recall, Store + clic o shift + clic = store, alt + clic = clear; messaggi `store|recall|clear <n>` e `load`.

**New**: prima cella (`NEW_W` = 40) del v8ui gp_preset.js; `newClick()`: il primo clic accende "Sure?" (`sure`, `Task` di 2 s), il secondo chiama `newproject()`; il messaggio `New` chiama `newproject()` senza conferma. `newproject()`: manda `<t> newstate` ai sampler (gp_smp.js: manopole di tutte le modalità a `DEF` e ricarica di `S.initFile`, il primo file ricevuto con `replace`, cioè l'argomento della voce), poi rimette i controlli di `uiNames()` e `s<t>_mode|tune|rev|freeze|source|slices|cut|bars|play` al loro `_parameter_initial` (o 0; bpm 120), motori per primi, e infine `newstate` al motore (gp_engine.js: `newTrack()` per ogni traccia tenendo il motore della voce, root 0, scala chrom, mask piena, `dump()`). Il banco non cambia.

| Parte dello stato | Dove la prende | Come la rimette |
|---|---|---|
| sequencer | `savestate` a gp_engine.js (outlet 0): JSON nel dict `gp_engstate`, chiave `json` (`glob` root/scale/mask, per traccia `p`, `slots` piatti [d1, a1, …], `reg`) | `loadstate`: clamp ai LIMITS, destinazioni limitate a `dests(i)`, poi `dump()` |
| controlli della patch | per varname: `bpm`, `vol1..8`, `snd<t>_engine`, `snd<t>_<e>_<k>` di tutti i motori | `setvalueof`, prima i `_engine` |
| sampler | `<t> savestate <wav>` alle voci (outlet 1 → route 1..8): gp_smp.js fa `writewave` del buffer e scrive nel dict `<t>_gpsmpstate` knobs (5 modalità × 4, piatti), `kit` (inizi delle fette o 0), `name` | dict, poi `<t> loadstate <wav>` (knobs, kitStarts, `replace` del wav, `fixedName` per tenere il nome originale), poi i controlli `s<t>_mode` (per primo), tune, rev, freeze, source, slices, cut, bars, play |

Il banco è `data/presets/gp_presets.json` (`{version, slots: {"<n>": {saved, engine, ui, smp}}}`), scritto con `Dict.export_json` a ogni store e clear e letto con `import_json` al caricamento. Il percorso viene da `this.patcher.filepath` (cartella del progetto). Gli array salvati hanno sempre più di un elemento: un dict di Max trasforma un array di un elemento in un valore singolo.

Percorsi di rete: se il progetto è aperto da `\\CexStation\WorkAI\...` (non dal disco locale), `patcher.filepath` è nella forma `CexStation:/WorkAI/...`. Dict (`import_json`, `export_json`) e `File` la accettano; `buffer~` (`writewave`, `replace`) no: "jsoundfile_writefloats: could not create output stream" in scrittura e "cannot open parser for this file" in lettura (anche la forma `//CexStation/WorkAI/...` non va). Per questo `gp_smp.js` scrive il `.wav` con `File` (`writeWav`: RIFF float 32 bit, canali e frequenza del buffer, `peek` a blocchi di 8192 frame) e lo rilegge con `File` (`readWav`: `sizeinsamps <n> <ch>`, `sr`, `poke`, poi `postload()`); `readWav` legge anche i `.wav` copiati così come sono (PCM 16/24/32 bit, `WAVE_FORMAT_EXTENSIBLE`, chunk extra saltati); `writewave` e `replace` restano come riserva per gli altri formati (aiff, flac, mp3), che quindi dal percorso di rete non si rileggono.

Campioni dei preset: `gp_preset.js` manda `savestate <progetto>/data/samples/` e `loadstate <progetto>/data/samples/ <wav vecchio>`. `gp_smp.js` tiene `S.srcPath` (file da cui arriva il buffer: impostato da `replace <percorso>`/`drop`, azzerato da kit e registrazione; `replace` senza percorso, la vecchia finestra di scelta, non dà il percorso e lo azzera) e `S.dirty` (vero dopo `normalize`). Allo store (`keepSample`): file noto e non modificato → copiato a blocchi di 64 KB con `File` (`copyFile`) in `data/samples/<nome>`, o riusato se lì c'è già un file con lo stesso nome e la stessa grandezza; altrimenti il buffer va in `writeWav`. Il nome finisce nello stato (`file`). L'esistenza dei file si controlla con `Folder` (`listDir`): `new File(percorso)` su un percorso inesistente cerca il solo nome nel search path di Max (es. `snare.aiff` nei tutorial) e lo troverebbe. Aperto dal percorso di rete, Max apre anche due copie della patch: `store` e `clear` rileggono il banco dal disco prima di scriverlo.

Da sapere: ogni script tiene un riferimento fisso ai suoi `Dict` (`STATE`, `DICTS`). Un dict creato con `new Dict(nome)` e non più referenziato può sparire prima che l'altro script lo legga: è successo al primo test, con lo stato del sequencer vuoto.

### Voci: abstraction in `patchers/`

| Traccia | Voce | note | gate | matrice (m_*) |
|---|---|---|---|---|
| 1–2 | `gp.poly~ mono` | come la 3, ma la nota singola va sempre sulla voce 1 (pitch con glide) | ADSR (aperto per la durata del gate) | `m_<motore>_<param>` per ogni manopola del motore |
| 3 | `gp.poly~` | `note` + `notes` (accordo): una voce MC per nota | come sopra, per voce | come sopra, a tutte le voci |
| 4 | `gp.kick~` | pitch (48 = 50 Hz) | colpo | come sopra |
| 5 | `gp.snare~` | pitch del tono (48 = 180 Hz) | colpo | come sopra |
| 6 | `gp.hat~` | sposta le frequenze (48 = Tone) | colpo | come sopra |
| 7–8 | `gp.smp~ <traccia> <file>` | secondo la modalità: altezza (48 = originale), fetta, campione del kit | colpo + inviluppo AR | A, B, C, D, tune, freeze |

- **gp.kick~**, **gp.snare~**, **gp.hat~** (e la vecchia **gp.synth~**): la stessa abstraction generica (`voice()` in genera_patch.js) attorno a `gen~ gp_synth|gp_kick|gp_snare|gp_hat` (codice in `code/*.genexpr`). `route note gate mod`: `gate <vel> <ms>` diventa `vel`, `glen` (durata del gate in ms) e `trig` (contatore: ogni cambio è un colpo); `note`, `mod`, `engine <e>` e `<id>_<param> <v>` (manopole) vanno dritti al gen~.
- **gp.poly~** (`polyVoice()` in genera_patch.js): `v8 gp_poly.js #1` → `mc.gen~ gp_synth @chans 8` → `mc.mixdown~ 1` → `*~` (guadagno dall'uscita 1 di gp_poly.js al `loadbang`: 1 con `mono`, 0.5 senza). Con l'argomento `mono` (tracce 1–2) una nota singola va sempre sulla voce 1. `gp.synth~` (voce mono) è ancora generata ma non è più usata. L'allocatore tiene `endAt[v]` (fine del gate per voce) e `cnt[v]` (contatore trig); a ogni `gate <vel> <ms>` assegna ogni nota in attesa (`note` o `notes`) alla voce con `endAt` più piccolo e manda `setvalue <v> note|vel|glen|trig`. Tutti gli altri messaggi passano invariati al `mc.gen~`, che li dà a tutte le voci. `gp.poly~.maxpat` e `gp_poly.js` sono nel `.maxproj`.
- **Motori**: tabella unica in `other/gp_sounds_def.js` (`SOUNDS[kind].engines[e] = {id, label, params}`, parametro = [nome, etichetta, min, max, iniziale, unità o enum, scala lin|oct|st|int, hint]). Il generatore espande nei `.genexpr`:
  - `@PARAMS` → per ogni motore e parametro `Param <id>_<nome>(init, min, max); Param m_<id>_<nome>(0);`
  - `@EFF <id>` → `x_<nome> = clamp(<id>_<nome> + modulazione, min, max)` con scala lin (+ m·mod·(max−min)), oct (× 2^(m·mod·3)), st (± 24 st), int (lin arrotondato)
  - `//@macro NOME … //@endmacro` e `@NOME`: blocchi di codice comuni (glide + ADSR, SVF dei synth)
  - Nei codebox di GenExpr le funzioni (es. `blep()` in gp_synth) devono stare prima di ogni istruzione, `Param` compresi.
  - Ogni codebox sceglie il motore con `if (engine < 0.5) … else if …`; i motori non scelti non vengono calcolati.
- **Synth** (`gp_synth.genexpr`): mono, glide esponenziale sulla nota (`nsm`), ADSR a stati; VA = due oscillatori con forma saw↔square↔triangle e polyBLEP, sub, rumore, SVF ZDF (Cytomic) LP/BP/HP con inviluppo; FM = 4 operatori sinusoidali, 8 algoritmi, indice con inviluppo, feedback su op 4; Pluck = Karplus-Strong su due corde (`delay` da 9600 campioni) con eccitazione filtrata, smorzamento e pettine di posizione; Macro = 5 modelli (supersaw, wavefolder, formanti, FM a 2 op, hard sync) + SVF passa-basso; FM6 = 6 operatori sinusoidali, 28 algoritmi con il routing del PreenFM2 (Xavier Hosxe, GPL v3): coefficienti `e<m><p>` (m modula p) e `k<n>` (portanti) calcolati da `al`, operatori dal 6 all'1, archi verso l'alto (3>4, 4>6) col campione precedente (`q3`, `q4`), feedback sull'operatore in cima (3, 4 o 6, storia in `lo4`/`lo2`), indice × inviluppo `ienv` (I.Decay), niente glide (`x_glide = 0`), uscita = media delle portanti.
- **Slot FX** (`fxSlot()` in genera_patch.js, `code/gp_fx.genexpr` → `patchers/gp_fx.gendsp`): un `gen~ gp_fx` per traccia fra voce e `live.gain~`. Param `type` (0 off, 1 LP ladder, 2 HP, 3 BP, 4 notch: SVF TPT; 5 crush, 6 fold, 7 wrap, 8 drive), `a`, `b`, `fxmix` (non `mix`, che è un operatore di gen), con smoothing. Controlli `fx<t>_label|type|a|b|mix` in fondo al modulo Sound (MOD_Y + 208), mostrati da gp_sound.js per la traccia selezionata e nascosti da gp_browse.js e gp_cdpui.js con i loro pannelli; nei preset con `uiNames()`. Effetti a tempo (tipi 9 delay, 10 reverb, 11 comb+, 12 comb-): Param `fxc`, `fxsync` (indice di `FX_SYNC`, stesso ordine nel genexpr) e `stepms` (da `expr 15000./$f1`, quindi BPM interno o misurato in Ext). Una `Delay dl` comune a delay, pre-delay e comb, scritta a ogni campione; cambi di tempo con dissolvenza di 30 ms fra due letture; reverb = 4 allpass + 8 linee (Householder), pulite per 33000 campioni quando si cambia tipo. Nomi da evitare in gen~ perché sono operatori: `mix`, `lt`, `t60`. Controlli `fx<t>_c|sync|synclab` visibili solo da `FX_TIMED` in su; `fxsel <t>` (menu tipo e sync) → gp_sound.js per nomi e visibilità.
- **Drum**: kick 808 (sinusoide con caduta di pitch, click), 909 (+ rumore in passa-banda), FM (modulatore con indice che decade e feedback); snare 808 (due toni + rumore passa-alto), 909 (tono con caduta + rumore in passa-banda), Clap (N battiti di rumore + coda, passa-banda); hihat 808 (sei quadre + rumore, passa-alto risonante), Noise (rumore in passa-banda), FM (inarmonico con feedback). Tutti con tanh finale.
- **Master**: `live.gain~` stereo (`master`, -6 dB) prima del `ezdac~`.
- **Volume**: dopo ogni voce un `live.gain~` (`vol1`…`vol8`, -70..+6 dB, iniziale -6 dB) verso il Master e `send~ gp_mix`.
- **Pannello Sound** (`soundPanel()` in genera_patch.js, `v8 gp_sound.js`): per ogni traccia 1–6 un `live.tab snd<t>_engine` (synth: 5 motori, i cicli su `e < 5` in gp_sound.js e gp_preset.js) e, per ogni motore, fino a 14 `live.dial snd<t>_<e>_<k>`, tutti sovrapposti nello stesso punto; ogni manopola → `prepend <id>_<param>` (enum con min ≠ 0 via `+ min`) → voce; il tab → `prepend engine` → voce e → `prepend engsel <t>` → gp_sound.js. Lo script mostra e nasconde i controlli con `obj.hidden`: al `loadbang` (`init`) nasconde tutto, allinea voci (`<t> engine <e>`) e motore (`eng <t> <e>`) ai menu, poi segue `sel <t>` dal motore. Per i sampler (tracce 7–8) mostra il loro pannello, che sta nello stesso modulo: i controlli si chiamano `s<t>_<nome>` e la lista dei nomi è `SMP` in gp_sound.js (label, mode, view, drop, A–D, tune, rev, freeze, rec, source, slices, cut, play, bars, browse, kit, cdp, norm; la stessa lista è in gp_browse.js e gp_cdpui.js).
- **Matrice e motori**: `eng <t> <e>` a gp_engine.js azzera gli amount `m_` del vecchio motore sulla voce, riporta a none gli slot con indice oltre le destinazioni del nuovo, rimanda le somme e i menu. Le destinazioni di 1–6 vengono da `SOUND_DESTS[kind][eng]`, scritta dal generatore fra `// <SOUNDS>` e `// </SOUNDS>` in gp_engine.js (con `ENG_DEFAULT`).
- **gp.smp~**: motore `gen~ gp_smp` + controllo `v8 gp_smp.js`.

I due sampler partono con `snare.aiff` e `cym.aiff`, i campioni inclusi in Max. Il buffer di ciascun sampler si chiama `<traccia>_gpsmp` (`7_gpsmp`, `8_gpsmp`); `<traccia>_gptmp` serve a caricare i kit. Max sostituisce `#1` solo all'inizio di un nome, per questo i nomi per traccia sono nella forma `7_gpsmp` e `1_gpcv_pitch`.

#### Sampler `gp.smp~`: struttura

| Parte | Ruolo |
|---|---|
| `gen~ gp_smp` (`patchers/gp_smp.gendsp`, codice in `code/gp_smp.genexpr`) | motore: 2 voci a testina con dissolvenza di 5 ms (one-shot, slice, kit), 16 grani con finestra di Hann (granulare, freeze), oscillatore wavetable, scrittura nel buffer (registrazione). Uscite: audio, posizione di lettura 0..1 (-1 = silenzio), stato della registrazione |
| `v8 gp_smp.js <traccia>` | traduce note/gate/mod e pannello in parametri del motore; calcola le fette (uguali o sui transienti: salto di energia logaritmica su blocchi di 512 campioni); carica i kit concatenando i file nel buffer principale; registrazione (dimensiona il buffer a 1/2/4 battute, poi normalizza) |
| `buffer~ <t>_gpsmp` → `info~` | a lettura completata manda il nome del file e il bang di fine caricamento allo script |
| `selector~ 2` | sorgente della registrazione: `adc~ 1` o `receive~ gp_mix` (il mix delle 8 tracce, inviato dalla patch principale con `send~ gp_mix`) |
| `snapshot~` | posizione di lettura (33 ms) e stato della registrazione (50 ms) verso lo script e la vista |
| `v8ui gp_smpview.js` (patch principale) | forma d'onda (1024 picchi letti dal buffer), fette, testina, FREEZE, REC e marker dei parametri: `marks <etichetta> <da> <a> ...` (a < 0 = linea), calcolati da `gp_smp.js` per ogni modalità con durata e frame del buffer |
| `normalize` | porta il picco del buffer a 0.95; viene fatto anche alla fine di ogni registrazione |

I parametri del motore sono tutti `Param`: un colpo è un cambio del contatore `trig`, la registrazione parte o si ferma a ogni cambio di `rec`. Le regioni (`rs`, `re`) sono normalizzate 0..1, così lo script non deve conoscere la frequenza di campionamento. Il messaggio `smp <buffer>` collega il `Buffer` del codebox al buffer della traccia.

Nel pannello, per ogni sampler: modalità (`live.tab`), vista con `dropfile` sopra (file = carica, cartella = kit), manopole A–D (etichette cambiate dallo script con `_parameter_shortname`), Tune, Mod, Rev, Freeze, Rec, sorgente, numero di fette, taglio, battute da registrare, browse, cdp, kit.

**Browser dei campioni** (`sampleBrowser()` in genera_patch.js, `v8ui gp_browse.js`, varname `smpbrowser`): un solo browser per i due sampler, sopra il modulo Sound, nascosto all'apertura. Il bottone `browse` del pannello t → `prepend browse <t>` → browser, che nasconde i controlli `s<t>_*` (in presentazione resterebbero disegnati sopra la v8ui anche se creata dopo) e si mostra; `shut` (✕, Esc) fa il contrario. gp_sound.js lo nasconde quando cambia la traccia selezionata. Uscite: 0 `replace <file>` → `buffer~ gp_prev` (bang a lettura finita → browser: forma d'onda, durata, avvio del preview), 1 `start`/`stop` → `play~ gp_prev` (bang di fine → `prepend done`), 2 `<t> replace <file>` → route delle voci (così gp_smp.js conosce il percorso per i preset), 3 → `opendialog fold` → `prepend addfolder`, 4 volume → `*~` → master (entrambi i canali). Tastiera: `[key]` (uscita ASCII: 28–31 frecce, 13 Invio, 8 Backspace, 27 Esc) → `prepend kbd`. Nomi riservati di v8ui da non usare come messaggi: `open` (apre l'editor dello script) e `key`. Il preview parte con 90 ms di ritardo scorrendo con le frecce (Task), per non leggere ogni file. Le cartelle si leggono con `Folder` (`filetype` "fold" = cartella). Stato in `data/browser.json` ({roots, recent, last} come stringa JSON nella chiave `json`), escluso da git.

**Pannello CDP** (`cdpPanel()` in genera_patch.js; `v8ui gp_cdpui.js` varname `smpcdp`, 435×238, nello stesso punto del browser; `node.script gp_cdp.js @autostart 1`; `buffer~ gp_cdpprev` + `play~ gp_cdpprev` → `*~ 0.5` → master). Il bottone `cdp` del pannello t → `prepend cdp <t>`; come il browser nasconde i controlli `s<t>_*` e `smpbrowser` (e viceversa), e gp_sound.js lo nasconde al cambio di traccia.
- Uscite della v8ui: 0 → node.script, 1 → route delle voci (`<t> writeto <wav>`, `<t> replace <wav>`, `<t> kit <cartella>`), 2 → motore (`savestate`, per leggere root e mask da Dict `gp_engstate`), 3 → `buffer~ gp_cdpprev`, 4 → `play~ gp_cdpprev`.
- Render: la v8ui fa scrivere al sampler il suo buffer in `data/cdp_tmp/src_<t>.wav` (`writeto` in gp_smp.js, che mette nome e frame in Dict `<t>_gpsmpname`; per gli ibridi anche l'altro sampler), legge il BPM (`getnamed("bpm")`) e manda `render <id> <motion> <src> <src2|-> <bpm> <root> <m0..m11> <base> [chiave valore …]`.
- Motore Node (`gp_cdp.js`): legge il WAV (PCM 8–32, float, extensible), lo scrive mono a 24 bit in `data/cdp_tmp/work/in.wav` (`in2.wav` ricampionato se la frequenza è diversa), per le ricette `spectral` fa `pvoc anal 1 … -c1024` all'inizio e `pvoc synth` alla fine, lancia i passi con `execFile` (cwd = cartella di lavoro, `CDP_MEMORY_BBSIZE=1024`, una sola render alla volta), normalizza a 0.891 di picco e scrive `<base>_<id>_<nn>.wav` + `.txt` in `data/samples/cdp/`. Risposte: `cdp_status`, `cdp_done <file> <secondi> <durata>`, `cdp_error <testo>` (ultime righe dell'output CDP). `discard <wav>` cancella wav e txt. Le ricette partono verso la v8ui 300 ms dopo l'avvio (`cdp_recipe`, `cdp_param`, `cdp_recipesdone`).
- Ricette (`data/cdp_recipes.json`): `id, group, name, desc, spectral, pair, params[{key,label,min,max,def,x,int,tv,win}], steps[{ana, args}]`. Nei token degli argomenti: `@in`, `@in2`, `@out`, `@data:<nome>` (file generato: `scale_midi`, `scale_hz`, `varibank`, `freeze`, `slices`, `repeats`, `vdat`), `{chiave}` (valore della manopola; se `tv` e la variante non è sober diventa un file breakpoint con random walk di 24 punti, profondità 0.25 o 0.6 dell'intervallo), `{=espressione}` con `p, dur, bpm, beat, step (1/16), seed, root, mask, Math`. Varianti: sober = `def`, extreme = `x`, unstable = metà strada.
- Catene e kit (fase 4): la v8ui scrive il lavoro in JSON nel Dict `gp_cdpjob` (chiave `json`: `{steps:[{recipe,motion,params}], count, src, src2, bpm, root, mask, base}`) e manda `job`; node.script lo legge con `maxApi.getDict`. `steps` = passi fissati con **+** (`chain` nella v8ui: indice della ricetta, variante, copia dei valori) più la ricetta selezionata. `render()` esegue `runRecipe()` per ogni passo (ogni passo in `data/cdp_tmp/work` svuotata, risultato normalizzato in `data/cdp_tmp/work_chain/stepN.wav`, input del passo dopo). `count` > 1: cartella `<base>_<ids>_kitNN` con `01.wav`…, copia 1 con i valori delle manopole, le altre con `vary()` (±`spread` = 0.25 dell'intervallo) e seed `seed0 + v·101 + tentativo·37`, ridotto a 1–250 per CDP (`stutter` vuole seed ≤ 256); se CDP rifiuta una copia riprova fino a 3 volte, poi usa i valori delle manopole; se fallisce la cartella viene cancellata. Risposta `cdp_kit <cartella> <secondi> <n>`; Keep → `<t> kit <cartella>`; `discard` cancella file o cartelle solo dentro `data/samples/cdp`. Log in `kit.txt` o nel `.txt` del file.
- `win`: il parametro è in finestre di analisi e CDP accetta al massimo il numero di finestre del file; il motore lo limita a `dur·sr/(points/4) − 1` (Blur extreme su un rullante corto andava fuori range).
- Correzioni trovate provando: `spectstr` non legge il file → `stretch time`; `quirk` va in crash → Multiply; `repeater` non ha `-s`; `wrappage` vuole 2–16 canali in uscita; il file di accordatura di `superaccu` è in MIDI; `crumble` scrive solo 8/16 canali → Iterate; `stutter` e `scramble` vogliono un'uscita di almeno 1 s (`Math.max(1.01, dur·len)`); `stutter` accetta silenzi solo da 0.05 in su, e con 0 vuole anche silmin e silmax a 0.

### MIDI: `code/gp_midi.js`

`v8 gp_midi.js` (2 inlet, 7 outlet) nella patch principale:

- **Clock**: `live.tab clockmode` (Int / Ext) → `== 0` → `gate 1 1` fra `metro` e il motore (Ext chiude il metro) e → `prepend mode`. `rtin` → inlet 1: 250 start = `reset` al motore + 1 al toggle Play, 251 continue = 1, 252 stop = 0, 248 clock = `bang` al motore ogni 6 impulsi dallo Start (`clocks`). BPM = 60000 · 48 / 24 / (tempo di 48 impulsi, `NAVG`), mandato arrotondato al numero `bpm` (outlet 4, quindi anche `steptime` e metro) solo se il valore non arrotondato si scosta di più di 0.8 dall'ultimo mandato (isteresi: con 24 impulsi e arrotondamento oscillava fra due interi, i v8 girano nel thread principale). Niente Song Position Pointer (`rtin` dà solo i byte real-time): Continue riprende dal passo corrente. `port <nome>` a `rtin` (outlet 0; `none` senza scelta, perché rtin parte sulla prima porta).
- **Note**: riceve la stessa lista dell'outlet 0 di gp_engine.js (`<t> note|notes|gate|mod …`, funzione `list()`); `note`/`notes` riempiono `pend[t]`, `gate <vel> <ms>` manda note on (`0x90 | ch-1`, velocity = vel × 127) e una `Task` per il note off dopo `ms`; ogni nota ha un gettone, così una nota ribattuta non viene spenta dal vecchio note off. `mod` → CC 1 se cambia. Byte uno per volta a `midiout` (outlet 1, con `port <nome>`). `play 0`, `panic` (closebang), cambio di porta o di canale spengono le note accese.
- **Porte**: al loadbang (dopo il tempo) `t b b b`: `midiinfo` (bang a sinistra = uscite) riempie l'umenu `midiout`, `-1` a destra = ingressi riempie `midiclockin`, poi `init`: gp_midi.js inserisce `none` in cima ai due menu, rilegge `data/midi.json` (Dict, JSON in una stringa come gp_browse.js) e rimette `clockmode`, `midi<t>_ch` (`setvalueof`, che passano dai loro collegamenti) e le porte (`setsymbol`). Ogni cambio riscrive il file. L'umenu manda il nome come lista di parole: `joinName()` le riunisce.
- **Riga della traccia**: volume 82 px, poi `live.tab midi<t>_sw` (INT / MIDI, x 1232, 78 px) → `prepend sw <t>`, `live.menu midi<t>_ch` (ch 1 … ch 16, x 1313, 50 px) → `prepend chsel <t>` (indice 0–15), `live.text cv<t>_btn` (x 1368, 62 px) → `cvopen <t>`. `cvopen` nasconde interruttore e canale e mostra al loro posto `cv<t>_pout|gout|mout` (43 px a passi di 45), una riga alla volta (`cvRow`): niente pannello sovrapposto, perché in presentazione i controlli live.* si disegnano uno sull'altro. I menu CV vanno anche a `prepend cvout <t> <k>` per la scritta del pulsante. `cfg.ch` = canale in uso (0 = INT), `cfg.chan` = canale memorizzato; in `data/midi.json` la chiave `ch` ha lo stesso significato di prima, `chan` è nuova e facoltativa. Lo script scrive nei controlli con `set` (nessun ritorno) e ignora `sw` / `chsel` prima di `init`. `all <0|1>` da `midiall_int|midi`; `status()` scrive nel commento `midistatus`.
- **Motore interno spento**: `sendActive(t)` (a `init` e a ogni cambio di interruttore o canale) manda `<t> active <0|1>` (outlet 5, 0 con un canale) a `route 1 … 8` → voce e slot FX della traccia, e `midich <t> <canale>` (outlet 6) a gp_sound.js. Nei `gen~` `Param active(1)`: gp_synth, gp_kick, gp_snare, gp_hat avvolgono tutta la catena dei motori in `if (active > 0.5)` (uscita 0, per i synth in tutte le 8 voci del poly~); gp_smp ignora i colpi nuovi, salta la nuvola di grani e azzera out1 (la registrazione resta); gp_fx mette il tipo a 0 (bypass). gp_poly.js e gp_smp.js (funzione `active`) passano il messaggio al gen~. gp_sound.js tiene `midiCh[t]` e in `paint()` (dopo ogni `show()` e a ogni `midich` della traccia selezionata) mette in grigio [0.42] gli attributi di colore dei controlli visibili (live.dial activedialcolor/activeneedlecolor, live.tab e live.text activebgoncolor, live.numbox activeslidercolor), salvando i colori originali al primo grigio; riscrive il commento `sndtitle` e manda `dim 0|1` alla v8ui `s<t>_view` (gp_smpview.js: COL verde o grigio).
- Su Windows Max non ha porte virtuali: per Live sullo stesso PC serve loopMIDI. Le porte "MIDI 2.0 Loop Devices" di Windows MIDI Services non compaiono in Max 9.2.2.

### Uscite CV: `gp.cv~ N`

Ogni traccia genera tre segnali, tarati per Expert Sleepers ES-8 / ES-9 (±10 V, 1.0 = 10 V), raggiungibili anche con `[receive~ N_gpcv_pitch]`, `[receive~ N_gpcv_gate]` e `[receive~ N_gpcv_mod]`:

- **pitch** = (nota − 36) / 120, cioè 0.1 per ottava = 1 V/ottava, con 0 V = C2.
- **gate** = 0.5 (5 V) per la durata del gate; a ogni nota scende a 0 per 2 ms (retrigger).
- **mod** = 0..0.5 (0–5 V).

Nella patch principale tre `live.menu` per traccia (`cv<t>_pout|gout|mout`, off / 1–16) mandano `pout|gout|mout <n>` a `gp.cv~`: per ogni segnale un `*~` (0 se off, 1 altrimenti) e un `dac~ 1` che riceve `set <n>`. Le uscite 1–2 portano anche il Master.

## Rigenerare le patch

Le patch sono generate da `other/genera_patch.js`:

```
node other/genera_patch.js
```

**Lo script sovrascrive le .maxpat.** Se modifichi una patch a mano in Max, non rilanciarlo, oppure riporta prima le modifiche nello script.

## Struttura

| Cartella | Contenuto |
|---|---|
| `patchers/` | patch principale e abstraction delle voci (`.maxpat`) |
| `code/` | motore del sequencer (`gp_engine.js`), allocatore della voce polifonica (`gp_poly.js`), preset (`gp_preset.js`), browser dei campioni (`gp_browse.js`), pannello e motore CDP (`gp_cdpui.js`, `gp_cdp.js`), script v8/v8ui dell'interfaccia e dei controller, codice GenExpr delle voci (`*.genexpr`) |
| `media/` | file audio, immagini, video |
| `data/` | setup del Roto-Control, banco dei preset in `presets/` (`gp_presets.json`; `p<NN>_t<7|8>.wav` solo negli slot salvati prima di `samples/`), campioni dei preset in `samples/` (risultati CDP in `samples/cdp/`); ricette CDP in `cdp_recipes.json`; file di lavoro di CDP in `cdp_tmp/` (escluso da git); stato del browser in `browser.json` (escluso da git) |
| `externals/` | external di terze parti usati solo da questo progetto; `cdp/` = programmi CDP8 del pannello CDP (solo in locale, escluso da git) |
| `other/` | generatore delle patch (`genera_patch.js`), tabella dei motori (`gp_sounds_def.js`), generatori degli schemi |

## Prossimi passi

Idee da fare (30/12/2026; idee da J. Anthony Allen, *Advanced Music Theory*, 2026). Le note tecniche sono un punto di partenza, da rivedere quando si implementa.

- [x] **Phasing**: fatto il 30/12/2026, vedi [Motore](#motore-codegp_enginejs). Provato dall'utente.
- [x] **Accordi non per terze**: fatto il 30/12/2026, vedi **Armonia** in [Motore](#motore-codegp_enginejs). Provato dall'utente.

## Note e cronologia

- 05/12/2026: creato lo scheletro del progetto.
- 05/12/2026: sequencer generativo a 8 tracce (pitch/gate/mod), 6 voci, uscite CV.
- 05/12/2026: fix `gp.sampler~` (file iniziale via `patcherargs`, niente errore "#1: can't open" se aperta da sola); disattivato `autoorganize` del progetto, che spostava README e script.
- 05/12/2026: nuova interfaccia con panoramica grafica (v8ui) e pannello di dettaglio con live.dial / live.tab.
- 05/12/2026: solo per traccia (pulsante S nella panoramica), combinabile su più tracce.
- 05/12/2026: sampler con forma d'onda, nome del file e drag&drop; punto di partenza limitato alla durata del campione (prima un file corto poteva risultare muto).
- 05/12/2026: fix dei nomi per traccia: `#1` va a inizio nome (`7_gpsmp`, `1_gpcv_pitch`); prima i sampler condividevano un unico buffer e le uscite CV di tutte le tracce avevano gli stessi nomi.
- 05/12/2026: controller Launchpad Mini MK3 (gp_launchpad.js) con viste Pattern ed Edit.
- 05/12/2026: schema SVG della mappatura del Launchpad e istruzioni nel README.
- 06/12/2026: Launchpad: colonna destra = selezione in entrambe le viste (doppio tocco = Edit); Mute (CC 98) e Solo (CC 95) come modificatori tenuti; Solo + Reset = toglie i solo. Il parser MIDI gestisce anche il rilascio dei tasti (CC valore 0).
- 06/12/2026: nuovo sampler gp.smp~ al posto di gp.sampler~: motore gen~ a 6 modalità (one-shot, slice, kit, granulare, loop a tempo, wavetable), freeze, registrazione da ingresso o mix, fette uguali o sui transienti, kit da cartella, vista v8ui.
- 06/12/2026: marker dei parametri nella vista del sampler, pulsante normalize, rate della mod a tempo (ratei, 1/16 … 4/1), UI tradotta in inglese (regola: tutte le UI in inglese, documentazione in italiano).
- 06/12/2026: rimossa la modalità loop del sampler (gen~: wavetable passa a mode 4, via loopms/loff/lpos; gp_smp.js: mode 0..4). Launchpad: `closebang` -> `release` spegne i LED 11–99 e rimanda `0E 00` (Live mode). README con `media/patch_ui.png`.
- 06/12/2026: volumi `live.gain~` per traccia (al posto di `*~ 0.25`, iniziale -12 dB); drum su `gen~` (`code/gp_kick|snare|hat.genexpr`): `gate <vel> <ms>` -> `vel` + `trig` (contatore), `note`, `mod` e i parametri del pannello passano dritti al gen~; pannello Drum con tre gruppi di live.dial sovrapposti mostrati/nascosti con `thispatcher` (`script show|hide drum_<voce>_<param>`), segue `sel 4|5|6` dal motore; `gp.cv~` riceve `pout|gout|mout <0..16>`: `*~` a 0 se off, `dac~ 1` con `set N`; gate 0.5 con 2 ms a 0 di retrigger, mod × 0.5.
- 06/12/2026: default neutri (`DEFAULT` unico in gp_engine.js, hits 0, oct 4, range 0); scala come `glob.mask` di 12 note (`g key <pc>` dalla tastiera `v8ui gp_keys.js`, `g keys <root> <mask>` verso di essa, scala 9 = custom, i preset accendono la mask da Root); matrice di modulazione: `slots[3] {d, a}` per traccia, `dests(i)` = none + destinazioni della voce + Seq prob/gate/range; alla voce vanno gli amount sommati `m_<param>` (drum: Param m_* nei genexpr; synth: `pak` + `expr` sul cutoff; sampler: m_A..m_D, m_tune in gp_smp.js); le destinazioni del sequencer si applicano in `bang()`; pannello con `umenu` riempiti da `d m<k>d clear|append|set` e `live.numbox` per gli amount; master `live.gain~` stereo; drum e sampler con riferimento nota 48.
- 06/12/2026: destinazione `freeze` per il sampler (`m_freeze` in gp_smp.js: freeze effettivo = pulsante + m_freeze · mod > 0.5, calcolato in `freezeOut()` a ogni mod e mandato solo se cambia); `dlabels` dal sampler al motore (`voiceDests(i)` sostituisce le etichette A–D, `sendDestMenus()`); tooltip con l'attributo `hint` delle box (`P.hint`, testi in `HINTS` in genera_patch.js).
- 06/12/2026: matrice a 5 slot (`NSLOT = 5` in gp_engine.js, `ps m1d … m5a`, DETAIL e pannello Modulation con 5 righe).
- 06/12/2026: controller Roto-Control (`gp_roto.js`, v8): pagine rhythm / sound / mod sui controlli della patch trovati per varname, pulsanti = selezione traccia; riga Roto-Control nella patch (live.tab `rotopage`, numeri per canale e CC).
- 07/12/2026: motori a scelta per le tracce 1–6: `gp_sounds_def.js` (tabella dei motori), `gp_synth.genexpr` (VA, FM, Pluck, Macro, mono con glide e ADSR) e drum riscritte (kick 808/909/FM, snare 808/909/Clap, hihat 808/Noise/FM) con `@PARAMS`/`@EFF`/macro espansi dal generatore; abstraction `voice()` unica; pannello Sound (`gp_sound.js`, hidden) al posto del pannello Drum; matrice con destinazioni per motore (`SOUND_DESTS`, `eng t e`); Roto-Control a 4 pagine (rhythm, sound 1, sound 2, mod); pannello Modulation spostato in una colonna a destra (x 1148), finestra 1400 × 760.
- 07/12/2026: traccia 3 polifonica con MC: abstraction `gp.poly~` (`mc.gen~ gp_synth @chans 8`, allocatore `gp_poly.js` con `setvalue`), `POLY` e parametro `chord` (LIMITS 1–4) in gp_engine.js, `noteFor(tr, v, range, add)` con i gradi dell'accordo; manopola chord nel gruppo Melody (DETAIL), tastiera Notes larga 250 px per lasciare posto; nomi Arp → Poly in overview, ring e schemi. Da sapere: la patch va aperta dal `.maxproj` (aperta da sola non trova gli script in `code/`).
- 07/12/2026: Roto-Control a 4 banchi: le frecce < > scelgono la pagina; setup in `data/roto_setup.json` (canali 16–13, stessi CC), `gp_roto.js` con pagina dal canale e feedback su tutti i banchi; schema SVG aggiornato.
- 07/12/2026: `gp_ring.js` con due viste (`view ring|mod`): cerchio più grande (raggio da tutta l'altezza meno la riga del nome, punti in proporzione) e anteprima della modulazione in una seconda v8ui a [1148, 122, 230, 64]; slot della matrice spostati a `MY + 96 + k·22`.
- 07/12/2026: layout B a tre moduli (Rhythm · melody, Sound, Modulation) sotto la panoramica, con sfondi `panel`; anteprima della modulazione sopra la matrice; i pannelli dei sampler 7–8 stanno nel modulo Sound e sono mostrati da gp_sound.js (`SMP`, varname `s<t>_<nome>`), tolto il commento `snd_smpnote`; nuovi screenshot (`patch_ui.png`, `sound_synth.png`, `sound_drum.png`).
- 08/12/2026: preset a 16 slot (`gp_preset.js`, v8ui nella barra in alto): `savestate`/`loadstate` in gp_engine.js (dict `gp_engstate`) e gp_smp.js (dict `<t>_gpsmpstate`, buffer in `writewave`, `fixedName`), controlli della patch per varname (numero BPM con varname `bpm`), banco `data/presets/gp_presets.json`.
- 08/12/2026: preset con il progetto aperto dal percorso di rete: `writeWav` / `readWav` con `File` in gp_smp.js al posto di `writewave` / `replace` di buffer~; `store` e `clear` rileggono il banco; `fname` tiene il nome se la lettura fallisce (nome vuoto).
- 08/12/2026: campioni dei preset in `data/samples/` (`keepSample`, `copyFile`, `listDir`, `S.srcPath`, `S.dirty` in gp_smp.js; `samplesDir()` in gp_preset.js); `readWav` con PCM 16/24/32 bit e chunk extra; `loadstate` con il `.wav` vecchio come riserva.
- 08/12/2026: browser dei campioni `gp_browse.js` (v8ui `smpbrowser`, `sampleBrowser()` nel generatore) al posto del bottone replace: Library/Project/Recent, filtro, preview su `buffer~ gp_prev` + `play~`, `[key]` → `kbd`; gp_sound.js lo nasconde al cambio di traccia.
- 08/12/2026: gp_browse.js controlla con `Folder` che `data/browser.json` esista prima di `import_json` (altrimenti "dictwrap: file not found").
- 08/12/2026: pannello CDP dei sampler (fasi 0–3): `gp_cdp.js` (node.script), `gp_cdpui.js` (v8ui `smpcdp`), `data/cdp_recipes.json` (36 ricette), `cdpPanel()` nel generatore, `writeto` in gp_smp.js; limite `win` per i parametri in finestre e uscita minima di 1 s per stutter/scramble. Tolto l'external `cdp.distort~` (cartella `D:\Musica Elettronica\Strumenti\cdp-max` e package in Documenti\Max 9).
- 08/12/2026: `externals/cdp/` con i programmi CDP8 usati dalle ricette (+ DLL MinGW e `LICENSE_CDP8.txt`), in `.gitignore`; `gp_cdp.js` cerca `pvoc.exe` prima lì e poi in `D:/Musica Elettronica/Strumenti/CDP8/CDPR8/_cdp/_cdprogs`. Se una nuova ricetta usa un programma in più, va copiato anche in `externals/cdp/`.
- 08/12/2026: gp_roto.js: costante `POLY` (come in gp_engine.js); pagina sound 2, manopola 8 = `chord` sulle tracce polifoniche, `lock` sulle altre. Setup (`Lock/Chd`) e schema rigenerati.
- 08/12/2026: `gain()` in genera_patch.js con `init = -6`; Master a -6 dB.
- 08/12/2026: tracce 1–2 su `gp.poly~ mono` (al posto di `gp.synth~`); `POLY = [1,1,1,0,0,0,0,0]` in gp_engine.js e gp_roto.js; gp_poly.js: argomento `mono` (nota singola sulla voce 1) e uscita 1 con il guadagno (1 o 0.5) al `loadbang`.
- 08/12/2026: campioni CDP verificati; roadmap del README aggiornata (CDP e accordi fatti, fase 4 CDP aperta).
- 08/12/2026: CDP fase 4: catene e kit ×8 (`job` via Dict `gp_cdpjob`, `runRecipe()`/`render()`/`vary()` in gp_cdp.js, `chain`/`kit` in gp_cdpui.js), test CLI `chain`; seed CDP 1–250; stutter con silenzio 0 coerente.
- 08/12/2026: New (`newproject()` in gp_preset.js, `newstate` in gp_engine.js e gp_smp.js); `onwheel()` in gp_browse.js (Max dà circa 0.2 per scatto: × 15 = 3 righe).
- 08/12/2026: sampler: `play <0..3>` in gp_smp.js (`PLAY` fixed/step/note/random; indice = Slice + passo, + nota-48, o `S.rnd` scelto a ogni `gate`), `stepnum <s>` da gp_engine.js prima di `note` sulle tracce `SMP`; manopola A = Slice/Sample. Generatore: `lbutton()` (live.text in modalità bottone → `t b` → message box), barra Load/Kit/Norm/CDP a y0+23, vista a y0+44 alta 54, riga in basso slices · cut · `s<t>_play` · bars; New dentro gp_preset.js (tolta la message box, titolo di nuovo a 220).
- 08/12/2026: gp_roto.js: outlet 2 con i nomi delle manopole della pagina corrente (`labels()`, `ALIAS`), commento nella riga Roto-Control (io di gp_roto [2, 3] nel generatore, `HINTS.rotolabels`); genera_schema_roto.js: righe sampler one-shot/slice/kit/grain/wave.
- 08/12/2026: Max 9.2.2: progetto verificato. gp_cdp.js scrive l'errore di un `job` (stack + JSON) in `data/cdp_tmp/last_error.txt`; al primo avvio dopo l'aggiornamento un render ha dato un `cdp_error` vuoto ("Error"), non ripetuto dopo il riavvio.
- 08/12/2026: idee dal PreenFM2 e licenza GPL v3 (`LICENSE`): sorgente mod 5 = steps (`tr.seq`, `modseq`, `seq`/`seqpos`, editor in gp_ring.js), `arp` 0–6 (`arpNotes`), slot FX (`gp_fx.genexpr`, `fxSlot()`, `fx<t>_*`), motore synth FM6 (`f6`, 14 manopole, 28 algoritmi). Verificato in Max: steps, arp/chord, riga FX, FM6 con Algo 21, console pulita in play.
- 09/12/2026: `gp_midi.js` (clock esterno con `rtin` e `gate 1 1` sul metro, note out con `midiout`, `midiinfo` per i menu delle porte, `data/midi.json` in .gitignore); menu `midi<t>_ch` accanto a P/G/M; nel generatore `midiObj` e io di `gate`, `rtin`, `midiinfo`, `==`; `gp_midi.js` nel `.maxproj`. Test in Node del clock (scratch) e prova in Max con il GS Wavetable Synth.
- 09/12/2026: prova con Live 12 e loopMIDI (`loopMIDI Port` nei due sensi): sync di Play/Stop/tempo e note su Drift ok; `NAVG = 48` e isteresi sul BPM. Live tiene l'ASIO della Focusrite: Max aperto dopo dà `ad_asio` error e audio muto (MIDI ok).
- 09/12/2026: tracce con canale MIDI → motore interno e FX spenti (`active` nei gen~), pannello Sound grigio. CPU di Max 38% → 23% di un core con i tre synth sul MIDI.
- 29/12/2026: sezione uscite accanto alle tracce rifatta: `midi<t>_sw`, `cv<t>_btn`, `midiall_*`, `midistatus`, `cfg.chan` in gp_midi.js. Test in Node ok; da provare in Max.
- 29/12/2026: slot FX con delay, reverb, comb+ e comb- a tempo. Provati in Node, da compilare e ascoltare in Max.
- 29/12/2026: matrice → slot FX: `FX_DESTS` in gp_engine.js, in fondo a `dests()` (gli slot salvano l'indice, quindi le destinazioni nuove vanno solo aggiunte in fondo). Messaggi `<t> fxm m_fx… <amount>` e `<t> fxm modv <v>`: in main `route fxm` li manda al gen~ gp_fx e il resto alla voce (i gen~ delle voci non conoscono questi Param). Nomi da gp_sound.js con `fxlabels <t> <a> <b> <c>`. `eng()` riallinea gli slot su Seq e FX quando cambia il numero di manopole.
- 30/12/2026: phasing "In place" (mockup C). `other/test/phasing_test.js`: uscita identica al motore vecchio con phasing spento (60 sequenze, 454.379 messaggi), copia = originale spostato in 60 configurazioni. In Max: 88 passi su 88 corretti, clic veri, preset salvato e richiamato, console pulita. Max carica un `.maxproj` solo se la cartella ha lo stesso nome del progetto.
- 30/12/2026: accordi da insiemi, "Harmony strip" (mockup A). `other/test/harmony_test.js`: 9.600 accordi giusti sui 20 insiemi, scala, cambi, arpeggio, phasing, preset, Launchpad. `phasing_test.js` con il motore di 8dd5bd9: uscita identica con thirds. In Max: 56 accordi giusti, cambi a inizio battuta, clic veri, preset nuovo e vecchio, console pulita. Le righe di aiuto su sampler e CV sono passate nei tooltip.
- 30/12/2026: schema del Launchpad con le quattro viste, luci prese da `gp_launchpad.js`.
- 30/12/2026: insiemi gemelli. `harmony_test.js`: 11.520 accordi giusti sui 24 insiemi, coppie verificate su vettore di intervalli e forma. In Max su una copia del progetto: fascia e tasto Twins visti. Provato dall'utente (31/12/2026).
