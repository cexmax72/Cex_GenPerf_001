# Cex_GenPerf_001

Sistema generativo per la performance live in **Max 9** (Cycling '74).

Il primo modulo è un **sequencer generativo a 8 tracce**. Ogni traccia produce tre segnali, come una coppia CV/gate più un terzo CV:

- **pitch**
- **gate**
- **mod**

Le tracce pilotano synth, drum sintetizzate e drum sampler interni a Max, e possono uscire come CV verso un sistema Eurorack.

## Requisiti

- Max 9.x: serve l'oggetto `[v8]` (JavaScript moderno), incluso in Max 9.
- Opzionale: un'interfaccia audio DC-coupled (tipo Expert Sleepers ES-8) per mandare i CV all'Eurorack.
- Opzionale: un Novation Launchpad Mini MK3 e un Melbourne Instruments Roto-Control come controller.
- Opzionale: Node.js, solo per rigenerare le patch con `other/genera_patch.js`.

## Avvio rapido

1. Apri `Cex_GenPerf_001.maxproj` in Max 9.
2. La patch principale si apre in presentation mode.
3. Accendi l'audio (ezdac~) e attiva **Play**.
4. All'apertura tutte le tracce sono **vuote** e uguali (16 passi, 0 colpi, nessuna melodia, nessuna modulazione): clicca una traccia nella panoramica e alza **hits** nel pannello di dettaglio, oppure premi **R** sulla riga.
5. Regola **BPM**, **Root**, **Scale** e le note della tastiera **Notes**.

## Funzionalità

### Sequencer: `code/gp_engine.js`

- Ritmi **euclidei** per traccia (`len`, `hits`, `rot`). Lunghezze diverse fra le tracce danno polimetria.
- **Probabilità** dei colpi, **divisore di clock** e durata del **gate** in % del passo.
- Melodia da un registro tipo **Turing machine** (`loop`, `lock`), quantizzata sulle **note accese della tastiera** (globale): le 9 scale preset (Scale) accendono i tasti partendo da Root, poi puoi aggiungere o togliere note e la scala diventa **custom**.
- Terzo CV di **modulazione** con 5 sorgenti (S&H, random lento, LFO, rampa, inviluppo) e una **matrice** a 5 slot per traccia che la manda sui parametri del suono o del sequencer.
- Valori di partenza neutri e uguali per tutte le tracce: len 16, hits 0, rot 0, prob 100, div 1, gate 50, loop 8, lock 0, octave 4, range 0, sorgente S&H con rate 1/1, slot vuoti. Root C, scala chrom (tutte le note accese).
- Per ogni traccia: `mute`, `solo` e `rnd` per rimescolare ritmo e melodia. Il solo si può attivare su più tracce: suonano solo quelle in solo, e il mute ha comunque la precedenza. `reset` globale.

### Interfaccia

![Interfaccia della patch Cex_GenPerf_001 in modalità presentazione](media/patch_ui.png)

Dall'alto in basso:

| Zona | Contenuto |
|---|---|
| barra in alto | **Play**, **BPM**, **reset**; **Root** (C … B) e **Scale** (chrom, major, minor, dorian, phryg, pent M, pent m, harm, whole, custom); **Master** stereo in dB con meter (iniziale -12 dB, circa 0.25) e audio on/off |
| panoramica (sinistra) | le 8 tracce: nome, passi/colpi e rotazione, cerchio euclideo, step, probabilità, **M** / **S** / **R** |
| volumi e uscite CV (accanto alle righe) | per ogni traccia un fader di volume in dB con meter e tre menu **P** / **G** / **M**: uscita della scheda per pitch, gate e mod (off o 1–16) |
| dettaglio (destra) | cerchio grande della traccia selezionata, colpi/passi, forma della modulazione con sorgente e rate |
| controlli della traccia | **Rhythm** (steps, hits, rotate, prob %, div, gate %), **Melody** (octave, range, loop, lock) |
| Notes (accanto a Melody) | tastiera di un'ottava: le note accese (gialle) sono la scala della melodia per tutte le tracce; il pallino segna la tonica |
| sampler A e B | modalità (one-shot, slice, kit, grain, wave), forma d'onda con i marker, manopole A–D, Tune, Mod, Rev, Freeze, Rec (in / mix), fette, bar di registrazione, replace, kit, normalize |
| Drum (destra, sotto il cerchio) | sound design di kick, snare e hihat: **kick / snare / hihat** e le manopole della drum scelta. Segue la traccia selezionata. Vedi [Drum](#drum-gpkick-gpsnare-gphat) |
| Modulation (destra, in basso) | sorgente e rate del terzo CV della traccia selezionata e la matrice: 5 slot **destinazione + amount**. Vedi [Matrice di modulazione](#matrice-di-modulazione) |
| fondo | aiuto per il sampler e per le uscite CV, pulsante **init** del Launchpad, riga **Roto-Control** (pagina delle manopole, canale e CC). Vedi [Roto-Control](#roto-control-codegp_rotojs) |

Passando il mouse su manopole, fader, menu e tastiera compare un **tooltip** (in inglese) che spiega il controllo.

Il pannello è diviso in tre zone.

- **Panoramica** (`code/gp_overview.js`, oggetto `v8ui`): una riga per traccia con:
  - colore del tipo di voce: viola synth, corallo drum sintetizzate, verde drum sampler;
  - cerchio euclideo;
  - step con intensità proporzionale alla probabilità e playhead;
  - pulsanti **M** (mute), **S** (solo, anche su più tracce) e **R** (rimescola). Le tracce escluse appaiono attenuate.

  Un clic sulla riga seleziona la traccia.
- **Dettaglio** (`code/gp_ring.js`): cerchio euclideo grande della traccia selezionata, con playhead e anteprima della modulazione.
- **Sampler** (tracce 7 e 8): un pannello per sampler con modalità, forma d'onda, manopole, freeze e registrazione. Vedi [Sampler](#sampler-gpsmp).
- **Volumi**: un `live.gain~` per traccia (da -70 a +6 dB, iniziale -12 dB) accanto alla sua riga, con il meter del livello. Va al Master e al mix che il sampler può registrare.
- **Master**: `live.gain~` stereo (da -70 a +6 dB, iniziale -12 dB), come i volumi delle tracce.
- **Controlli**: `live.dial` raggruppati in **Rhythm** e **Melody**, più `live.tab` per root e scala e la tastiera **Notes**. Rhythm, Melody e Modulation agiscono sulla traccia selezionata.
- Tutta l'interfaccia (etichette, menu, testi grafici) è in **inglese**; la documentazione resta in italiano.

### Launchpad Mini MK3: `code/gp_launchpad.js`

Il Launchpad Novation Mini MK3 è un controller del sequencer. La griglia mostra i pattern in tempo reale con i colori del pannello, e i pad selezionano e modificano le tracce.

![Mappatura del Launchpad Mini MK3: vista Pattern e vista Edit](media/launchpad_mappatura.svg)

#### Collegamento

1. Collega il Launchpad via USB **prima** di aprire il progetto.
2. Apri `Cex_GenPerf_001.maxproj`. La patch mette il Launchpad in modalità Programmer e accende la griglia.
3. Se la griglia resta spenta, o se hai ricollegato il Launchpad a patch aperta, premi **init** in fondo al pannello.
4. Chiudendo la patch, il Launchpad torna alla **configurazione di fabbrica**: tutti i LED si spengono e il controller passa dalla modalità Programmer alla modalità Live (quella che usano i DAW). Lo fa un `closebang` che manda il messaggio `release` a `gp_launchpad.js`.

La patch usa la **seconda** interfaccia USB del Launchpad: `MIDIIN2 (LPMiniMK3 MIDI)` e `MIDIOUT2 (LPMiniMK3 MIDI)`. Devono essere attive in *Options → MIDI Setup*. La prima interfaccia (`LPMiniMK3 MIDI`) serve ai DAW e resta libera, per esempio per Ableton Live.

#### Colonna destra: selezione, mute e solo

La colonna destra di tasti tondi funziona allo stesso modo in entrambe le viste.

| Azione | Come |
|---|---|
| **selezionare una traccia** | premi il suo tasto nella colonna destra (bianco = traccia selezionata) |
| **aprire Edit su una traccia** | doppio tocco sul suo tasto nella colonna destra |
| **mute** | **tieni premuto Mute** (8° tasto in alto) e premi i tasti delle tracce: rosso = muta |
| **solo** | **tieni premuto Solo** (5° tasto in alto) e premi i tasti delle tracce: ambra = in solo. Puoi mettere in solo più tracce insieme. |
| **togliere tutti i solo** | tieni premuto Solo e premi Reset |

Mute e Solo funzionano come Shift: agiscono solo finché li tieni premuti, quindi non resta mai attiva una modalità per errore. Mentre li tieni, la colonna destra mostra chi è in mute o in solo. Quando li lasci, torna a mostrare la selezione e le tracce che non suonano restano attenuate. I tasti Mute e Solo restano un po' accesi finché c'è almeno una traccia in mute o in solo.

#### Riga in alto (tasti tondi)

| Tasto | Funzione |
|---|---|
| 1 **Play** | avvia / ferma il sequencer; resta allineato con Play nel pannello (verde = in riproduzione) |
| 2 **Reset** | riporta tutte le tracce al passo 1 · con Solo tenuto: toglie tutti i solo |
| 3 **Pattern** | passa alla vista Pattern (bianco = vista attiva) |
| 4 **Edit** | passa alla vista Edit |
| 5 **Solo** | da tenere premuto: la colonna destra mette in solo le tracce |
| 6 **<** | Pattern: pagina precedente · Edit: traccia precedente |
| 7 **>** | Pattern: pagina successiva · Edit: traccia successiva |
| 8 **Mute** | da tenere premuto: la colonna destra mette in mute le tracce |
| logo | si colora come la traccia selezionata |

#### Vista Pattern

Ogni riga della griglia è una traccia: la **1 in alto**, la **8 in basso**. I colori sono quelli del pannello: viola per i synth (1–3), corallo per le drum sintetizzate (4–6), verde acqua per i sampler (7–8).

- Gli 8 pad di una riga mostrano 8 passi del pattern:
  - colore pieno = colpo, più intenso quanto più alta è la probabilità;
  - colore tenue = passo vuoto;
  - spento = oltre la lunghezza della traccia;
  - **bianco** = playhead, che si accende pieno quando il colpo suona.
- **<** e **>** scorrono le pagine: passi 1–8, 9–16, 17–24, 25–32.
- **Premere un pad** di una riga, come premere il tasto della traccia nella colonna destra, seleziona la traccia. La traccia compare nel pannello di dettaglio di Max ed è quella su cui lavora la vista Edit.
- Le tracce che non suonano, perché in mute o escluse dal solo, appaiono attenuate.

#### Vista Edit

Modifica la **traccia selezionata**. Ogni riga è un parametro con 8 valori a barra: premi il pad del valore che vuoi. Il pad **bianco** indica il valore attuale, mentre i pad colorati a sinistra mostrano quanto è "piena" la barra.

| Riga | Parametro | Valori degli 8 pad (da sinistra) |
|---|---|---|
| 1 | steps: passi (lunghezza del pattern) | 4 · 6 · 8 · 10 · 12 · 16 · 24 · 32 |
| 2 | hits: colpi euclidei | 1 · 2 · 3 · 4 · 5 · 6 · 7 · 8 |
| 3 | rotate: rotazione | 0 · 1 · 2 · 3 · 4 · 5 · 6 · 7 |
| 4 | prob %: probabilità | 12 · 25 · 37 · 50 · 62 · 75 · 87 · 100 |
| 5 | div: divisore del clock | 1 · 2 · 3 · 4 · 6 · 8 · 12 · 16 |
| 6 | octave: ottava | 1 · 2 · 3 · 4 · 5 · 6 · 7 · 8 |
| 7 | range: ampiezza melodica (gradi) | 0 · 2 · 4 · 7 · 10 · 12 · 16 · 24 |
| 8 | lock %: 100 = melodia in loop | 0 · 15 · 30 · 45 · 60 · 75 · 90 · 100 |

- **Colonna destra**: sceglie la traccia da modificare (bianco = selezionata). In alternativa usa **<** e **>**. Anche qui puoi tenere premuto Mute o Solo per mettere in mute o in solo le tracce.
- Valori diversi da quelli degli 8 pad, per esempio 9 colpi o 20 passi, si impostano con le manopole del pannello. Il Launchpad mostra la barra fino al valore più vicino per difetto.
- Gate, sorgente e velocità della modulazione, mute e solo non sono in questa vista: si regolano dal pannello, oppure dalla vista Pattern per mute e solo.

#### Note tecniche

| Cosa | Messaggio (Programmer's Reference Manual Novation) |
|---|---|
| modalità Programmer | `F0 00 20 29 02 0D 0E 01 F7` (all'avvio e con **init**) |
| ritorno alla configurazione di fabbrica | LED 11–99 a `0 0 0`, poi modalità Live `F0 00 20 29 02 0D 0E 00 F7` (alla chiusura della patch) |
| LED RGB | `F0 00 20 29 02 0D 03 (03 <indice> <r> <g> <b>)… F7`, valori 0–127 |
| pad 8×8 | Note On 11–88 (riga 1 in basso, velocity 0 al rilascio) |
| colonna destra | CC 19–89 |
| riga in alto | CC 91–98 · logo = indice 99 |

I LED vengono aggiornati solo quando cambiano. Lo schema `media/launchpad_mappatura.svg` si rigenera con `node other/genera_schema_launchpad.js`.

### Roto-Control: `code/gp_roto.js`

Il **Melbourne Instruments Roto-Control** controlla la traccia selezionata con le sue 8 manopole motorizzate. Gli 8 pulsanti selezionano le tracce. Lavora in **MIDI mode** con CC a 7 bit, in entrambe le direzioni: quando cambi traccia o pagina, oppure muovi un controllo col mouse o col Launchpad, le manopole si spostano da sole sul valore nuovo.

![Mappatura del Roto-Control: manopole per pagina e pulsanti = tracce](media/roto_mappatura.svg)

#### Configurazione in ROTO-SETUP

Il setup MIDI di fabbrica del Roto-Control non va bene: ha assegnata solo la manopola 1 (CC 0, canale 1), le altre manopole e i pulsanti non mandano nulla. Il setup per la patch si crea una volta sola con l'app **ROTO-SETUP** (Melbourne Instruments, provata con la versione 4.0.0), con il Roto-Control collegato via USB:

1. Il Roto-Control deve essere in modalità **MIDI** (si cambia col tasto **MODE**). In ROTO-SETUP, in alto a sinistra, deve comparire **MIDI** con il setup in uso (es. **SETUP 01**) e il banco di controlli **1-8**.
2. Clicca una manopola nell'immagine del controller e compila il pannello **KNOB**:
   - **DISPLAY NAME**: `GP 1` … `GP 8` (il nome che compare sul display; la funzione cambia con la pagina)
   - **MIDI CH**: `16`
   - **MODE**: CC · **MIDI CC**: `70` … `77` · **RESOLUTION**: COARSE
   - **TYPE**: KNOB · **MIN VALUE** `0` · **MAX VALUE** `127` (i valori proposti)
3. Clicca un pulsante e compila il pannello **BUTTON**:
   - **DISPLAY NAME**: `Trk 1` … `Trk 8`
   - **MODE**: MIDI CC · **MIDI CH**: `16` · **MIDI CC**: `80` … `87`
   - **TYPE**: PUSH · **OFF VALUE** `0` · **ON VALUE** `127`
4. Non serve salvare: ROTO-SETUP scrive ogni campo direttamente sul Roto-Control, nel setup selezionato. Con **File > Export** puoi tenerne una copia su disco.

| Controlli | Nome | Tipo | Canale | CC |
|---|---|---|---|---|
| manopole 1–8 | GP 1 … GP 8 | knob 0–127, coarse | 16 | 70–77 |
| pulsanti 1–8 | Trk 1 … Trk 8 | push 0/127 | 16 | 80–87 |

Se preferisci altri valori, cambiali nella riga **Roto-Control** in fondo alla patch: **ch** è il canale, **knobs CC** il CC della manopola 1, **buttons CC** il CC del pulsante 1. La patch usa le porte MIDI `Roto-Control`.

Le **pagine** si scelgono nella stessa riga e valgono per la traccia selezionata:

| Pagina | Manopole 1–8 |
|---|---|
| **rhythm** | steps · hits · rotate · prob % · div · gate % · octave · range |
| **sound** | loop · lock · poi il suono: kick e snare = le 6 manopole del pannello Drum; hihat = Tone, Decay, Reso, Metal; sampler = A, B, C, D, Tune; synth = nessuna |
| **mod** | amount degli slot 1–5 della matrice · sorgente · rate · volume della traccia |

Le manopole senza parametro restano a zero. Lo script non ha una tabella dei controlli: li trova per nome nella patch (`varname`) e ne legge intervallo, curva e tipo dagli attributi `_parameter_*`. Quando giri una manopola imposta il controllo, che manda il valore al motore come un clic del mouse. Ogni 40 ms rilegge i controlli della pagina e rimanda il CC solo se il valore è cambiato. Per 300 ms dopo un tuo movimento non rimanda nulla a quella manopola, così il motore non le fa resistenza. Alla chiusura della patch i LED dei pulsanti si spengono.

### Matrice di modulazione

Ogni traccia ha una sorgente di modulazione (il terzo CV) e **5 slot**: in ognuno scegli una **destinazione** e un **amount** da -100 a +100 %. La sorgente va da 0 a 1; il valore effettivo del parametro è il valore della manopola più amount × mod, sulla scala del parametro. Più slot sulla stessa destinazione si sommano. Con gli slot su **none** la modulazione non tocca il suono ed esce solo come CV (menu **M**).

| Voce | Destinazioni del suono | Scala con amount 100 % |
|---|---|---|
| synth (1–3) | Cutoff (base 1200 Hz) | ±3 ottave |
| kick | Tune · Punch · P.Time · Decay · Drive · Click | Tune ±24 st; tempi ×/÷ 8; Punch, Drive, Click su tutta la loro escursione |
| snare | Tune · T.Decay · N.Decay · Color · Mix · Snap | Tune ±24 st; decay ×/÷ 8; Color ±3 ottave; Mix, Snap 0–1 |
| hihat | Tone · Decay · Reso · Metal | Tone ±2 ottave; Decay ×/÷ 8; Reso, Metal 0–1 |
| sampler (7–8) | le 4 manopole con il nome della modalità (es. grain: Position · Grain · Density · Spray) · Tune · Freeze | manopole 0–1; Tune ±24 st; Freeze si accende quando pulsante + amount × mod supera 0.5 |

Nei menu del sampler le destinazioni prendono il nome del parametro nella modalità corrente e si aggiornano quando cambi modalità. **Freeze** con amount positivo e una sorgente LFO o S&H accende e spegne il freeze a ritmo; con amount negativo e il pulsante Freeze acceso lo interrompe.

Per tutte le tracce ci sono anche tre destinazioni del sequencer: **Seq prob** (±100 % di probabilità), **Seq gate** (±100 % di durata del gate) e **Seq range** (±24 gradi di ampiezza melodica).

La **sorgente** (S&H, random, LFO, ramp, env) e il **rate** (1/16 … 4/1) sono nella prima riga del pannello. Il rate è a tempo: `1/1` è una battuta, `4/1` quattro battute. È il periodo dell'LFO, il passo del random lento e il decadimento dell'inviluppo.

### Sampler: `gp.smp~`

Il sampler delle tracce 7 e 8 ha **5 modalità**. In ognuna nota e gate hanno un ruolo diverso, e le quattro manopole **A B C D** cambiano nome e significato. Ogni modalità ricorda i propri valori delle manopole. La modulazione arriva dalla [matrice](#matrice-di-modulazione) (destinazioni: le quattro manopole con il loro nome, Tune e Freeze).

| Modalità | Cosa fa | Nota → | Gate → | Manopole A · B · C · D |
|---|---|---|---|---|
| **one-shot** | suona il campione da un punto di partenza | altezza (48 = C3 = originale) | colpo e durata | Start · Length · Attack · Release |
| **slice** | divide il campione in 4/8/16/32 fette, uguali o sui transienti | **quale fetta** suona (48 = la prima, più Shift) | colpo | Shift (prima fetta) · Length (della fetta) · Attack · Release |
| **kit** | i file di una cartella, uno per fetta | **quale campione** suona | colpo | come slice |
| **grain** | nuvola di grani (fino a 16) letti da una posizione | altezza dei grani | apre la nuvola | Position · Grain (10–500 ms) · Density (1–100/s) · Spray |
| **wave** | una finestra del campione diventa la forma d'onda di un oscillatore | altezza | inviluppo | Position · Window (64–4096 campioni) · Attack · Release |

Controlli comuni:
- **Tune**: trasposizione in semitoni.
- **Rev**: lettura al contrario.
- **Freeze**: congela il suono nel punto in cui si trova e lo tiene suonando come nuvola di grani, finché non lo spegni. Le note continuano a cambiarne l'altezza. Nella modalità grain congela la posizione dei grani.
- **Rec**: registra nel sampler 1, 2 o 4 battute (**1 bar / 2 bar / 4 bar**) dall'ingresso 1 della scheda audio (**in**) o dal mix delle tracce (**mix**). Alla fine la registrazione viene normalizzata e il pulsante si spegne. Premendo di nuovo Rec la registrazione si ferma prima.
- **4 / 8 / 16 / 32** e **equal / transient**: numero di fette e come tagliarle (uguali o sugli attacchi). Con *transient* le fette partono dagli attacchi più forti, quindi possono essere meno di quelle richieste.
- **replace**: sceglie un file. **kit**: sceglie una cartella (fino a 32 file audio, in ordine alfabetico) e passa alla modalità kit.
- **normalize**: porta il picco del campione a 0.95 (circa -0.4 dB), utile quando un file o una registrazione suona troppo basso.
- **Trascinare** sulla forma d'onda un file lo carica; una cartella la carica come kit.

La vista mostra la forma d'onda, le fette, la testina di lettura, gli stati FREEZE e REC e i **marker dei parametri** della modalità attiva:

| Modalità | Marker |
|---|---|
| one-shot | regione suonata, linee **start** ed **end** |
| slice / kit | fetta (o campione) che sta suonando con la parte suonata (Length), linea **shift** sulla prima fetta |
| grain | linea **pos**, regione **grain** (durata del grano), regione **spray** (dispersione) |
| wave | regione **window** (la finestra letta dall'oscillatore, con la sua lunghezza in campioni) e linea **pos** |

I marker seguono le manopole e la modulazione.

Struttura: il motore audio è un `gen~` (`code/gp_smp.genexpr`) con due voci di lettura per le modalità a testina, 16 grani per granulare e freeze, un oscillatore per la wavetable e la scrittura per la registrazione. Lo script `code/gp_smp.js` traduce note, gate, mod e pannello nei parametri del motore, calcola le fette, carica i kit (con un `buffer~` temporaneo) e gestisce la registrazione.

### Voci

| Traccia | Abstraction | Suono |
|---|---|---|
| 1–3 | `gp.synth~` | saw + sub quadra, filtro lores~ (cutoff 1200 Hz, modulabile) |
| 4 | `gp.kick~` | `gen~ gp_kick`: sinusoide con pitch envelope, click, saturazione |
| 5 | `gp.snare~` | `gen~ gp_snare`: tono + rumore passa-alto con snap |
| 6 | `gp.hat~` | `gen~ gp_hat`: rumore e onde quadre stile 808, passa-alto risonante |
| 7–8 | `gp.smp~ <traccia> <file>` | sampler a 5 modalità (vedi sopra), buffer~ `<traccia>_gpsmp` |

Cosa fa la modulazione di ogni voce lo decidi nella [matrice](#matrice-di-modulazione).

### Drum: `gp.kick~`, `gp.snare~`, `gp.hat~`

Le tre drum sintetiche sono motori `gen~` (`code/gp_kick.genexpr`, `gp_snare.genexpr`, `gp_hat.genexpr`). Il pannello **Drum** a destra mostra i controlli di una drum alla volta: selezionando la traccia 4, 5 o 6 (dalla panoramica o dal Launchpad) passa a quella drum; i tasti **kick / snare / hihat** la scelgono a mano. Ogni drum tiene i propri valori.

| Drum | Manopole |
|---|---|
| kick | **Tune** (±24 st) · **Punch** (pitch all'attacco, 1–8× la frequenza) · **P.Time** (durata della discesa di pitch, 5–200 ms) · **Decay** (50–2000 ms) · **Drive** (saturazione 1–10) · **Click** (colpo di rumore d'attacco) |
| snare | **Tune** · **T.Decay** (decadimento del tono, 10–500 ms) · **N.Decay** (decadimento del rumore, 30–1000 ms) · **Color** (passa-alto del rumore, 300–10000 Hz) · **Mix** (tono ↔ rumore) · **Snap** (colpo di rumore corto all'attacco) |
| hihat | **Tone** (taglio del passa-alto, 2–10 kHz, iniziale 6 kHz, anche l'altezza delle onde quadre) · **Decay** (10–1500 ms: corto = chiuso, lungo = aperto) · **Reso** (risonanza) · **Metal** (rumore ↔ sei onde quadre stile 808) |

La nota della traccia dà l'altezza (kick e snare, più Tune) o sposta il taglio (hihat), con riferimento C3 (nota 48, l'ottava 4 di partenza): kick 50 Hz, tono della snare 180 Hz, hihat al valore di Tone. La modulazione dei parametri si assegna nella [matrice](#matrice-di-modulazione).

### Uscite CV: `gp.cv~`

Ogni traccia può mandare pitch, gate e mod su un'uscita a scelta della scheda audio, per pilotare moduli Eurorack con un'interfaccia **DC-coupled**. I livelli sono tarati per **Expert Sleepers ES-8 / ES-9** (±10 V: 1.0 in Max = 10 V).

| Menu | Segnale | Livello |
|---|---|---|
| **P** | pitch | (nota - 36) / 120: 0.1 = **1 V/ottava**, C2 (nota 36) = 0 V |
| **G** | gate | **5 V** per la durata della nota; fra due note attaccate scende a 0 per 2 ms, così gli inviluppi ripartono |
| **M** | mod | da 0 a **5 V** |

Ogni menu va da **off** a **1–16** (ES-8: 8 uscite, ES-9: 16). Il numero è il canale di uscita di Max (`dac~`), quindi:
1. scegli la scheda in *Options → Audio Status* e controlla in *I/O Mappings* che i canali di uscita di Max corrispondano alle uscite fisiche;
2. le uscite **1 e 2** portano anche l'audio del Master: per le CV usa dalla 3 in su;
3. accendi l'audio della patch (pulsante in alto a destra): le CV sono segnali audio e senza DSP restano ferme.

Gli stessi segnali restano disponibili come `send~`: `N_gpcv_pitch`, `N_gpcv_gate`, `N_gpcv_mod`, da leggere con `[receive~]`. Con un'altra scheda DC-coupled la scala del pitch va ricontrollata: dipende da quanti volt corrispondono a 1.0.

## Struttura del repository

| Percorso | Contenuto |
|---|---|
| `Cex_GenPerf_001.maxproj` | file di progetto Max |
| `patchers/` | patch principale e abstraction delle voci |
| `code/gp_engine.js` | motore del sequencer |
| `code/gp_overview.js`, `code/gp_ring.js`, `code/gp_keys.js` | interfaccia grafica (v8ui): panoramica, cerchio di dettaglio, tastiera della scala |
| `code/gp_launchpad.js` | controller Launchpad Mini MK3 |
| `code/gp_roto.js` | controller Roto-Control (MIDI mode, CC) |
| `code/gp_smp.genexpr` | motore audio del sampler (GenExpr, inserito in `patchers/gp_smp.gendsp`) |
| `code/gp_kick.genexpr`, `gp_snare.genexpr`, `gp_hat.genexpr` | motori delle drum sintetiche (inseriti in `patchers/gp_kick.gendsp`, …) |
| `code/gp_smp.js`, `code/gp_smpview.js` | controllo del sampler (v8) e vista della forma d'onda (v8ui) |
| `other/genera_patch.js` | generatore delle `.maxpat` e dei `.gendsp` |
| `other/genera_schema_launchpad.js` | generatore dello schema del Launchpad (`media/launchpad_mappatura.svg`) |
| `other/genera_schema_roto.js` | generatore dello schema del Roto-Control (`media/roto_mappatura.svg`) |
| `media/` | immagini della documentazione: interfaccia della patch (`patch_ui.png`), schemi del Launchpad e del Roto-Control |
| `data/`, `externals/` | preset, external (per ora vuoti) |
| `Cex_GenPerf_001_PROGETTO.md` | note di progetto: architettura dettagliata e tabella dei parametri |

## Rigenerare le patch

```
node other/genera_patch.js
```

Lo script **sovrascrive** le `.maxpat` e i `.gendsp` in `patchers/`: il codice dei motori `gen~` (sampler e drum) si modifica nei `.genexpr` in `code/`, poi si rigenera. Se modifichi una patch a mano in Max, riporta prima le modifiche nello script.

`autoorganize` è disattivato nel `.maxproj`: con l'opzione attiva Max sposterebbe `README.md` in `other/` e lo script in `code/`.

## Roadmap

- [ ] Sync con Ableton Live (transport / Max for Live)
- [ ] Preset dei parametri (dict/JSON)
- [ ] Uscita MIDI verso Live
- [ ] Campioni preparati con CDP8 per i sampler

## Cronologia

- **05/12/2026**: scheletro del progetto; sequencer generativo a 8 tracce (pitch/gate/mod), 6 voci, uscite CV.
- **05/12/2026**: fix `gp.sampler~` (file iniziale via `patcherargs`, niente errore "#1: can't open" se aperta da sola); disattivato `autoorganize` del progetto, che spostava README e script.
- **05/12/2026**: nuova interfaccia: panoramica grafica delle tracce e pannello di dettaglio con live.dial al posto della griglia di number box.
- **05/12/2026**: aggiunto il solo per traccia (pulsante S), combinabile su più tracce.
- **05/12/2026**: sampler: forma d'onda, nome del file e drag&drop nel pannello; punto di partenza limitato alla durata del campione (i file corti risultavano muti).
- **05/12/2026**: fix sampler e CV: i nomi `gp.smp.#1` e `gp.cv.#1.*` non venivano sostituiti (Max sostituisce `#1` solo a inizio nome), quindi i due sampler condividevano un unico buffer e la forma d'onda restava vuota. Ora i nomi sono `<traccia>_gpsmp` e `<traccia>_gpcv_pitch|gate|mod`. Verificato in Max: caricamento con replace, forma d'onda e nome del file.
- **05/12/2026**: integrazione Launchpad Mini MK3 (vista Pattern ed Edit, mute/solo, trasporto, LED RGB).
- **05/12/2026**: README: schema della mappatura del Launchpad e istruzioni d'uso.
- **06/12/2026**: Launchpad: la colonna destra seleziona la traccia in entrambe le viste (doppio tocco = apre Edit); mute e solo si fanno tenendo premuto Mute (nuovo, 8° tasto in alto) o Solo; Solo + Reset toglie tutti i solo.
- **06/12/2026**: nuovo sampler `gp.smp~` (sostituisce `gp.sampler~`): motore gen~ con 6 modalità (one-shot, slice, kit, granulare, loop a tempo, wavetable), freeze, registrazione da ingresso o dal mix delle tracce, fette uguali o sui transienti, kit da cartella. Verificato in Max: caricamento, forma d'onda, slice, granulare, freeze, registrazione dal mix. Da verificare a orecchio: kit, loop, wavetable, drag & drop.
- **06/12/2026**: sampler: marker dei parametri nella vista per tutte le modalità, pulsante **normalize**; rate della modulazione a tempo (1/16 … 4/1); tutta l'interfaccia tradotta in inglese.
- **06/12/2026**: tolta la modalità **loop** del sampler (le modalità sono ora one-shot, slice, kit, grain, wave); alla chiusura della patch il Launchpad torna alla configurazione di fabbrica (LED spenti, modalità Live); screenshot dell'interfaccia nel README.
- **06/12/2026**: volume per ognuna delle 8 tracce (`live.gain~` con meter accanto alle righe); pannello **Drum** per il sound design di kick, snare e hihat, che segue la traccia selezionata (le tre drum passano a motori `gen~`); uscite CV selezionabili per traccia (pitch / gate / mod su uscita 1–16, tarate per ES-8/ES-9: 1 V/ottava, gate 5 V, mod 0–5 V). Verificato in Max: caricamento senza errori, meter attivi su tutte le tracce, pannello Drum che segue la selezione, cambio di uscita del pitch. Da verificare: suono delle drum a orecchio e tensioni reali con la ES-8/ES-9.
- **06/12/2026**: tastiera **Notes** per scegliere le note della scala (globale, scala **custom**); **matrice di modulazione** a 3 slot per traccia (destinazione + amount, verso i parametri del suono o del sequencer) al posto dei bersagli fissi e delle manopole Mod di drum e sampler; **Master** stereo in dB (-12 dB, circa 0.25); Tone dell'hihat 2–10 kHz; partenza senza melodia, con tutte le tracce vuote e i parametri a default; drum e sampler con riferimento C3 (nota 48). Verificato in Max: tastiera con scale preset e custom, matrice per traccia, audio dal master. Da verificare a orecchio: effetto delle destinazioni.
- **06/12/2026**: **Freeze** come destinazione della matrice per i sampler; nei menu della matrice le manopole del sampler hanno il nome del parametro della modalità (Position, Grain, Density, Spray …) al posto di Knob A–D; **tooltip** in inglese su manopole, fader, menu e tastiera. Verificato in Max: menu con i nomi in grain, freeze acceso e spento dall'LFO, tooltip al passaggio del mouse.
- **06/12/2026**: matrice di modulazione portata da 3 a **5 slot** per traccia; screenshot dell'interfaccia aggiornato. Verificato in Max: slot 4 e 5 con le destinazioni della traccia, valori ricordati per traccia.
- **06/12/2026**: controller **Roto-Control** (`gp_roto.js`): 8 manopole motorizzate sulla traccia selezionata, in tre pagine (rhythm, sound, mod), e 8 pulsanti per selezionare le tracce, in MIDI mode con CC (canale 16, CC 70–77 e 80–87, cambiabili dalla patch). Verificato in Max: valori mandati alle manopole per le pagine rhythm e sound (intervalli e curve letti dai controlli), LED del pulsante della traccia selezionata. Verificato con il Roto-Control (setup creato in ROTO-SETUP 4.0.0): pulsanti che selezionano le tracce, manopole che cambiano i controlli, motori che seguono traccia e pagina. Schema della mappatura in `media/roto_mappatura.svg`.
