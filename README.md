# Cex_GenPerf_001

Sistema generativo per la performance live in **Max 9** (Cycling '74).

Il primo modulo è un **sequencer generativo a 8 tracce**. Ogni traccia produce tre segnali, come una coppia CV/gate più un terzo CV:

- **pitch**
- **gate**
- **mod**

Le tracce pilotano synth e drum sintetizzate, con motori a scelta, e drum sampler, tutti interni a Max, e possono uscire come CV verso un sistema Eurorack.

## Requisiti

- Max 9.x: serve l'oggetto `[v8]` (JavaScript moderno), incluso in Max 9. Provato con Max 9.2.2.
- Opzionale: un'interfaccia audio DC-coupled (tipo Expert Sleepers ES-8) per mandare i CV all'Eurorack.
- Opzionale: un Novation Launchpad Mini MK3 e un Melbourne Instruments Roto-Control come controller.
- Opzionale: Node.js, solo per rigenerare le patch con `other/genera_patch.js`.
- Opzionale: i programmi di [CDP8](https://github.com/ComposersDesktop/CDP8) (Composers Desktop Project, Windows), cercati prima in `externals/cdp/` (copia locale dei 28 `.exe` usati dalle ricette più le DLL e la licenza LGPL, circa 20 MB, **esclusa da git**) e poi in `D:/Musica Elettronica/Strumenti/CDP8/CDPR8/_cdp/_cdprogs`, per il [pannello CDP](#pannello-cdp-codegp_cdpuijs-e-codegp_cdpjs) dei sampler. Il motore gira nel Node interno di Max (`node.script`), non serve installare Node. Vedi [Installare CDP](#installare-cdp-per-il-pannello-cdp).

### Installare CDP per il pannello CDP

I programmi CDP **non sono nel repository**. Chi scarica il progetto da GitHub, se vuole usare il pannello CDP dei sampler, li deve aggiungere. Senza CDP il resto della patch funziona normalmente: il pannello si apre ma Render risponde con un errore.

1. Scarica CDP8 per Windows dal sito ufficiale [composersdesktop.com](https://www.composersdesktop.com) (gratuito) oppure compilalo dai sorgenti di [ComposersDesktop/CDP8](https://github.com/ComposersDesktop/CDP8) (istruzioni in `building.txt`).
2. Crea la cartella `externals/cdp/` nel progetto e copiaci, dalla cartella dei programmi di CDP (`_cdp/_cdprogs/` nell'installazione), questi file:
   - **28 programmi**: `pvoc.exe`, `blur.exe`, `stretch.exe`, `focus.exe`, `superaccu.exe`, `strange.exe`, `hilite.exe`, `caltrain.exe`, `specfnu.exe`, `distort.exe`, `scramble.exe`, `splinter.exe`, `distwarp.exe`, `stutter.exe`, `repeater.exe`, `bounce.exe`, `extend.exe`, `retime.exe`, `modify.exe`, `wrappage.exe`, `grain.exe`, `crystal.exe`, `pitch.exe`, `filter.exe`, `combine.exe`, `formants.exe`, `newmorph.exe`, `reverb.exe`;
   - **4 librerie** che servono per farli partire: `libgcc_s_dw2-1.dll`, `libiconv-2.dll`, `libstdc++-6.dll`, `libxml2-2.dll`;
   - la licenza di CDP8 (LGPL 2.1), consigliata se ridistribuisci i programmi.
3. In alternativa non copiare niente: aggiungi il percorso della tua cartella `_cdprogs` alla lista `CDP_DIRS` all'inizio di `code/gp_cdp.js` (lo script usa la prima cartella della lista che contiene `pvoc.exe`).
4. Verifica: in Max apri il pannello CDP di un sampler con un campione caricato e premi **Render** su Blur; oppure, se hai Node.js, `node code/gp_cdp.js test <un file.wav> blur` deve rispondere `OK   blur`.

Funziona solo su Windows: i programmi sono `.exe`. Evita percorsi con spazi per la cartella del progetto, perché CDP non li gestisce bene.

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
- **Accordi** sulle tre tracce synth (1 Bass, 2 Lead, 3 Poly): `chord` = note per colpo (1–4), impilate per terze della scala a partire dalla nota della melodia (1 = nota singola, 3 = triade, 4 = settima). Con la scala chrom le "terze" sono toni interi: per accordi veri scegli una scala.
- **Accordi da insiemi** sulle stesse tracce, al posto delle terze: un insieme "casa" e uno "lontano" fra cui passare (vedi [Harmony](#harmony-accordi-da-insiemi)).
- **Arpeggiatore** sulle stesse tracce: `arp` (off, up, down, up/dn, rand, up x2, u/d x2) suona le note dell'accordo una per colpo invece che insieme, su una o due ottave (con `chord` 1 e i modi x2 alterna la nota e la sua ottava). Ogni giro prende una nuova nota della melodia come base. Il pattern riparte quando finisce o quando cambi `arp` o `chord`.
- Terzo CV di **modulazione** con 6 sorgenti (S&H, random lento, LFO, rampa, inviluppo, **steps**: step sequencer a 16 passi disegnato a mano) e una **matrice** a 5 slot per traccia che la manda sui parametri del suono o del sequencer.
- **Phasing**: una traccia segue un'altra e slitta di qualche passo ogni tot giri (vedi [Phasing](#phasing)).
- Valori di partenza neutri e uguali per tutte le tracce: len 16, hits 0, rot 0, prob 100, div 1, gate 50, loop 8, lock 0, octave 4, range 0, chord 1, arp off, sorgente S&H con rate 1/1, slot vuoti. Root C, scala chrom (tutte le note accese).
- Per ogni traccia: `mute`, `solo` e `rnd` per rimescolare ritmo e melodia. Il solo si può attivare su più tracce: suonano solo quelle in solo, e il mute ha comunque la precedenza. `reset` globale.

#### Phasing

Dall'idea di Steve Reich (*Piano Phase*; Allen, *Advanced Music Theory*, cap. 12). Il tasto **P** nella riga di una traccia la trasforma in una **copia**: suona gli stessi colpi e le stesse note di un'altra traccia, con il proprio suono, ottava, gate, probabilità, volume e modulazione. Parte dall'unisono e slitta finché ci ritorna.

Le manopole che la copia non usa lasciano il posto a queste, nello stesso punto del modulo Rhythm:

| Controllo | Funzione |
|---|---|
| **source** | traccia da seguire. Una traccia non può seguire se stessa né una copia: la manopola salta i numeri non validi |
| **every** | giri dell'originale fra uno slittamento e il successivo (1–16) |
| **slip** | passi di ogni slittamento, da -4 a +4: + va avanti, - resta indietro, 0 = fermo |
| **offset** | sfasamento attuale in passi (0 = unisono); si può impostare a mano |
| **Hold** | tiene lo sfasamento attuale |
| **Resync** | torna subito all'unisono |
| **Stop at 0** | si ferma da sola quando torna all'unisono |

- La copia rilegge quello che l'originale ha già suonato: se la melodia cambia (`lock` sotto 100) diventa un canone.
- Se l'originale è in mute, la copia continua. Una traccia seguita non può diventare una copia: il suo tasto P è spento.
- Accordi e arpeggi si copiano sulle tracce synth 1–3; le altre voci suonano la nota base.
- `reset` riporta le tracce al passo 1 e lascia gli sfasamenti come sono.
- Il **ritmo** si riallinea prima se colpi e passi hanno divisori comuni: 8 colpi su 12 passi tornano uguali dopo 3 slittamenti di un passo e lì cambia solo la melodia. Per un percorso lungo usa numeri come 7 su 12 o 5 su 16.
- Il phasing si salva nei preset. In quelli salvati prima resta spento.

#### Harmony: accordi da insiemi

Dall'idea di Allen (*Advanced Music Theory*, cap. 10): un gruppo di note ripetuto finché suona come casa, uno diverso che suona lontano, e il ritorno. Crea tensione e riposo anche senza tonalità.

Nel titolo del modulo Rhythm scegli **thirds** (terze della scala, come prima) o **sets** per ognuna delle tracce synth 1–3. Con sets l'accordo è un insieme fisso di note, scritto in semitoni e trasportato sulla nota della melodia: (016) = la nota, un semitono sopra, un tritono sopra. Se `chord` è a 1 passa da solo a 4, perché con una nota sola l'insieme non si sente. La **fascia Harmony** in basso vale per tutte le tracce su sets:

| Controllo | Funzione |
|---|---|
| **Home set**, **Away set** | i due insiemi, fra 24 di tre, quattro o cinque note: frecce < >, oppure trascina il nome in verticale |
| **Home**, **Away** | insieme in uso; il cambio arriva alla battuta successiva (subito a sequencer fermo) |
| **home bars**, **away bars** | battute prima del cambio automatico (1–16); **off** in uno dei due = cambi solo a mano |
| **Open** | alza di un'ottava una nota su due: accordo più largo e meno impastato |
| **Mirror** | un accordo su due è capovolto: stessi intervalli, disposti al contrario |
| **In scale** | porta le note sulla scala accesa, senza doppioni quando la scala lo permette. L'accordo perde parte del suo colore |
| **Twins** | mette in Away il **gemello** di Home: stessi intervalli, forma diversa. Le coppie sono tre: (0137)/(0146), (01348)/(03458), (01457)/(01258); premendo ancora si passa alla seguente. Il colore resta simile ma l'accordo è un altro |
| **Contrast** | quanto sono diversi gli intervalli dei due insiemi |

- `chord` decide quante note suonano; a 4, il massimo, un insieme di cinque note suona intero. Con meno note dell'insieme l'accordo è incompleto, con di più si ricomincia un'ottava sopra.
- L'**arpeggiatore** suona le note dell'insieme e riparte a ogni cambio fra Home e Away. Una copia in **phasing** ripete gli accordi dell'originale, quindi arriva "lontano" in ritardo.
- `reset` torna a Home se il cambio è automatico. Insiemi e battute si salvano nei preset; quelli salvati prima restano su thirds.

### Interfaccia

![Interfaccia della patch Cex_GenPerf_001 in modalità presentazione](media/patch_ui.png)

Dall'alto in basso:

| Zona | Contenuto |
|---|---|
| barra in alto | **Play**, **BPM**, **reset**; **New** (si riparte da capo, con conferma), **Store** e i 16 slot dei **preset** (vedi [Preset](#preset-codegp_presetjs)); **Root** (C … B) e **Scale** (chrom, major, minor, dorian, phryg, pent M, pent m, harm, whole, custom); **Master** stereo in dB con meter (iniziale -6 dB, circa 0.5) e audio on/off; nella seconda riga **Clock** (Int / Ext), porta **in** del clock, porta **MIDI out**, **all INT** / **all MIDI** (tutte le tracce insieme) e la scritta di stato in alto a destra (vedi [MIDI](#midi-clock-esterno-e-note-in-uscita-codegp_midijs)) |
| panoramica (tutta la larghezza) | le 8 tracce: nome, passi/colpi e rotazione, cerchio euclideo, step, probabilità, **P** / **M** / **S** / **R** |
| volumi, uscite CV e MIDI (a destra delle righe) | per ogni traccia un fader di volume in dB con meter, l'interruttore **INT / MIDI** (suono interno o note in uscita), il menu del **canale** MIDI (1–16) e il pulsante **CV**, che apre nella riga i menu **P** / **G** / **M** (uscita della scheda per pitch, gate e mod: off o 1–16) |
| modulo **Rhythm** | cerchio grande della traccia selezionata (playhead, colpi/passi, rotazione, probabilità, nome); manopole steps, hits, rotate, prob %, div, gate %, octave, range, loop, lock, chord (**thirds** / **sets** nel titolo) e arp (solo tracce synth 1–3); tastiera **Notes**: le note accese (gialle) sono la scala della melodia per tutte le tracce, il pallino segna la tonica |
| modulo **Sound** | suono della traccia selezionata: per le tracce 1–6 menu **Engine** e fino a 14 manopole del motore (7 per riga), per le tracce 7–8 il pannello del sampler (modalità, forma d'onda con i marker, manopole A–D, Tune, Rev, Freeze, Rec in / mix, fette, Play, bar di registrazione; barra Load, Kit, Norm, CDP sopra la forma d'onda); in fondo lo **slot FX** della traccia (tipo, Amount, Shape, Mix, più una manopola e Sync per delay, reverb e comb). Vedi [Pannello Sound e motori](#pannello-sound-e-motori) e [Sampler](#sampler-gpsmp) |
| modulo **Modulation** | sorgente e rate del terzo CV della traccia selezionata, anteprima della forma d'onda, matrice a 5 slot **destinazione + amount**. Vedi [Matrice di modulazione](#matrice-di-modulazione) |
| fascia **Harmony** | i due insiemi di note degli accordi, Home / Away, battute e disposizione. Vedi [Harmony](#harmony-accordi-da-insiemi) |
| fondo | riga **Roto-Control** (pagina delle manopole, canale e CC) e pulsante **init** del Launchpad. Vedi [Roto-Control](#roto-control-codegp_rotojs) |

I tre moduli corrispondono alle pagine del Roto-Control: rhythm, sound 1 / sound 2, mod.

Passando il mouse su manopole, fader, menu e tastiera compare un **tooltip** (in inglese) che spiega il controllo.

Il pannello è diviso in tre zone.

- **Panoramica** (`code/gp_overview.js`, oggetto `v8ui`): una riga per traccia con:
  - colore del tipo di voce: viola synth, corallo drum sintetizzate, verde drum sampler;
  - cerchio euclideo;
  - step con intensità proporzionale alla probabilità e playhead;
  - nelle tracce in phasing, l'originale in piccolo sopra la copia;
  - pulsanti **P** (phasing), **M** (mute), **S** (solo, anche su più tracce) e **R** (rimescola). Le tracce escluse appaiono attenuate.

  Un clic sulla riga seleziona la traccia.
- **Dettaglio** (`code/gp_ring.js`): cerchio euclideo grande della traccia selezionata, con playhead, nel modulo Rhythm; in phasing due cerchi, l'originale fuori e la copia dentro. Lo stesso script, in vista `mod`, disegna l'anteprima della modulazione nel modulo Modulation.
- **Sampler** (tracce 7 e 8): il pannello del sampler compare nel modulo Sound quando selezioni la traccia. Vedi [Sampler](#sampler-gpsmp).
- **Volumi**: un `live.gain~` per traccia (da -70 a +6 dB, iniziale -6 dB) accanto alla sua riga, con il meter del livello. Va al Master e al mix che il sampler può registrare.
- **Master**: `live.gain~` stereo (da -70 a +6 dB, iniziale -6 dB), come i volumi delle tracce.
- **Controlli**: `live.dial` di ritmo e melodia nel modulo Rhythm, più `live.tab` per root e scala e la tastiera **Notes**. I tre moduli agiscono sulla traccia selezionata.
- Tutta l'interfaccia (etichette, menu, testi grafici) è in **inglese**; la documentazione resta in italiano.

### Preset: `code/gp_preset.js`

Nella barra in alto, accanto a **reset**, ci sono il pulsante **Store** e **16 slot**. Un preset salva tutto quello che serve per ritrovare la performance:

| Parte | Cosa salva |
|---|---|
| sequencer | per ogni traccia steps, hits, rotate, prob, div, gate, octave, range, loop, lock, chord, sorgente e rate della mod, mute e solo; i 5 slot della matrice; il **registro Turing**, cioè la frase melodica in corso. Più Root, Scale, le note accese sulla tastiera, thirds / sets di ogni traccia e la fascia Harmony |
| synth e drum (tracce 1–6) | motore scelto e manopole di **tutti** i motori, così cambiando motore dopo il richiamo ritrovi anche gli altri suoni |
| sampler (tracce 7–8) | modalità, manopole A–D di ogni modalità, Tune, Rev, Freeze, sorgente, fette, taglio, battute, e il **contenuto del buffer**: file caricato, kit o registrazione |
| mix | volumi delle 8 tracce e BPM |

Restano fuori le impostazioni del setup: Master, uscite CV, Roto-Control e Launchpad.

**New** (prima cella della barra dei preset) riparte da capo, come all'apertura della patch. Il primo clic mostra **Sure?** per 2 secondi e solo il secondo clic conferma, così non si azzera tutto per sbaglio. Si riparte con tracce vuote ai valori iniziali, matrice vuota, mute e solo spenti, melodia nuova, Root C e scala chrom, motori e manopole iniziali, sampler in one-shot con il campione di partenza (snare.aiff e cym.aiff), volumi a -6 dB e 120 BPM. I preset salvati restano nel banco; Master, uscite CV e controller non cambiano.

| Azione | Come |
|---|---|
| **salvare** | clic su **Store** (diventa rosso), poi sullo slot. Scorciatoia: **shift + clic** sullo slot |
| **richiamare** | clic su uno slot pieno (grigio chiaro); lo slot richiamato è giallo |
| **cancellare** | **alt + clic** sullo slot |

Gli slot sono salvati subito su disco in `data/presets/gp_presets.json` e ricaricati all'apertura della patch. Il campione di ogni sampler viene copiato nella cartella dei campioni del progetto, `data/samples/`, e il preset ne tiene il nome: al recall il campione si rilegge sempre da lì, anche se il file originale viene spostato o cancellato.

| Contenuto del sampler | Cosa finisce in `data/samples/` |
|---|---|
| file caricato (drop o browser) e non modificato | una copia del file così com'è (stesso nome e formato); se c'è già un file con lo stesso nome e la stessa grandezza si riusa quello, se il nome è occupato da un altro file si aggiunge `_2`, `_3`... |
| buffer normalizzato, kit, registrazione | il buffer in un `.wav` 32 bit float (`<nome>.wav`, `kit_<cartella>.wav`, `rec_<data>_<ora>.wav`) |

Slot salvati prima di questa versione: il campione resta in `data/presets/p<slot>_t<traccia>.wav` finché lo slot non viene salvato di nuovo.

Apri il progetto **dal disco locale (`D:\Musica Elettronica\Progetti\Max\Cex_GenPerf_001`)**, non da un percorso di rete `\\CexStation\WorkAI\...`. Da quel percorso Max apre due copie della patch, e il `buffer~` non legge né scrive i file audio del progetto (i preset funzionano lo stesso per i `.wav`, che lo script legge da sé, ma `.aiff`, `.flac`, `.mp3` e i file trascinati nel sampler da percorsi di rete no).

Con **lock** a 100 la melodia richiamata è identica a quella salvata; con lock più basso riparte da lì e cambia come sempre.

### Matrice di modulazione

Ogni traccia ha una sorgente di modulazione (il terzo CV) e **5 slot**: in ognuno scegli una **destinazione** e un **amount** da -100 a +100 %. La sorgente va da 0 a 1; il valore effettivo del parametro è il valore della manopola più amount × mod, sulla scala del parametro. Più slot sulla stessa destinazione si sommano. Con gli slot su **none** la modulazione non tocca il suono ed esce solo come CV (menu **M**).

| Voce | Destinazioni del suono | Scala con amount 100 % |
|---|---|---|
| synth, kick, snare, hihat (1–6) | tutte le manopole del motore scelto, con il loro nome (es. VA: Shape · Detune · … · Cutoff · … · Release) | frequenze, tempi e rapporti ×/÷ 8 (±3 ottave); Tune ±24 st; menu e interi (Mode, Algo, Model, Bursts) a passi su tutta l'escursione; gli altri su tutta l'escursione |
| sampler (7–8) | le 4 manopole con il nome della modalità (es. grain: Position · Grain · Density · Spray) · Tune · Freeze | manopole 0–1; Tune ±24 st; Freeze si accende quando pulsante + amount × mod supera 0.5 |

Nei menu delle tracce 1–6 le destinazioni seguono il motore: cambiando **Engine** i menu mostrano i parametri del nuovo motore e ogni slot passa alla manopola nella stessa posizione (torna a none se il nuovo motore ha meno manopole); gli slot su Seq e FX restano dove sono.

Nei menu del sampler le destinazioni prendono il nome del parametro nella modalità corrente e si aggiornano quando cambi modalità. **Freeze** con amount positivo e una sorgente LFO o S&H accende e spegne il freeze a ritmo; con amount negativo e il pulsante Freeze acceso lo interrompe.

Tutte le tracce, sampler compresi, hanno anche i parametri dello **slot FX**, in fondo al menu: **FX** seguito dal nome che la manopola ha con l'effetto scelto (es. *FX Time*, *FX Feedbk*, *FX Decay*, *FX Freq*), **FX Mix**, la quarta manopola (*FX Damp* o *FX Sweep*, attiva solo con delay, reverb e comb) e **FX Sync**. Amount 100 % copre tutta la corsa della manopola. *FX Sync* sposta la divisione a passi (100 % = 14 posizioni) e agisce solo con Sync diverso da *free*; con Sync acceso *FX Time* del delay non ha effetto. La modulazione cambia a ogni passo del sequencer, come per i suoni.

Per tutte le tracce ci sono anche tre destinazioni del sequencer: **Seq prob** (±100 % di probabilità), **Seq gate** (±100 % di durata del gate) e **Seq range** (±24 gradi di ampiezza melodica).

La **sorgente** (S&H, random, LFO, ramp, env, steps) e il **rate** (1/16 … 4/1) sono nella prima riga del pannello. Il rate è a tempo: `1/1` è una battuta, `4/1` quattro battute. È il periodo dell'LFO, il passo del random lento, il decadimento dell'inviluppo e la durata dei 16 passi di steps.

Con la sorgente **steps** l'anteprima diventa un editor: 16 barre da 0 a 1 che disegni con il mouse (clic o trascinamento), con il passo corrente sottolineato mentre suona. Ogni traccia ha i suoi 16 valori, salvati nei preset.

### Sampler: `gp.smp~`

Il sampler delle tracce 7 e 8 ha **5 modalità**. In ognuna nota e gate hanno un ruolo diverso, e le quattro manopole **A B C D** cambiano nome e significato. Ogni modalità ricorda i propri valori delle manopole. La modulazione arriva dalla [matrice](#matrice-di-modulazione) (destinazioni: le quattro manopole con il loro nome, Tune e Freeze).

| Modalità | Cosa fa | Nota → | Gate → | Manopole A · B · C · D |
|---|---|---|---|---|
| **one-shot** | suona il campione da un punto di partenza | altezza (48 = C3 = originale) | colpo e durata | Start · Length · Attack · Release |
| **slice** | divide il campione in 4/8/16/32 fette, uguali o sui transienti | secondo **Play** (sotto) | colpo | Slice (la fetta scelta) · Length (della fetta) · Attack · Release |
| **kit** | i file di una cartella, uno per fetta | secondo **Play** | colpo | Sample (il campione scelto) · Length · Attack · Release |
| **grain** | nuvola di grani (fino a 16) letti da una posizione | altezza dei grani | apre la nuvola | Position · Grain (10–500 ms) · Density (1–100/s) · Spray |
| **wave** | una finestra del campione diventa la forma d'onda di un oscillatore | altezza | inviluppo | Position · Window (64–4096 campioni) · Attack · Release |

Controlli comuni:
- **Tune**: trasposizione in semitoni.
- **Rev**: lettura al contrario.
- **Freeze**: congela il suono nel punto in cui si trova e lo tiene suonando come nuvola di grani, finché non lo spegni. Le note continuano a cambiarne l'altezza. Nella modalità grain congela la posizione dei grani.
- **Rec**: registra nel sampler 1, 2 o 4 battute (**1 bar / 2 bar / 4 bar**) dall'ingresso 1 della scheda audio (**in**) o dal mix delle tracce (**mix**). Alla fine la registrazione viene normalizzata e il pulsante si spegne. Premendo di nuovo Rec la registrazione si ferma prima.
- **4 / 8 / 16 / 32** e **equal / transient**: numero di fette e come tagliarle (uguali o sugli attacchi). Con *transient* le fette partono dagli attacchi più forti, quindi possono essere meno di quelle richieste.
- **Play** (slice e kit): quale fetta suona ogni nota della traccia. Il riempimento delle note resta quello del modulo Rhythm.
  - **fixed** (iniziale): ogni nota suona la fetta scelta con la manopola **Slice**;
  - **step**: il passo k del pattern suona la fetta Slice + k (per tagliare un loop e riordinarlo con gli hit);
  - **note**: la nota sposta la fetta, C3 = la fetta scelta, un semitono = una fetta (il comportamento di prima);
  - **random**: una fetta a caso a ogni nota.
- La barra sopra la forma d'onda ha quattro bottoni. **Load**: apre il [browser dei campioni](#browser-dei-campioni-codegp_browsejs) per scegliere un file con il preview. **CDP**: apre il [pannello CDP](#pannello-cdp-codegp_cdpuijs-e-codegp_cdpjs) per trasformare il campione con CDP8. **Kit**: sceglie una cartella (fino a 32 file audio, in ordine alfabetico) e passa alla modalità kit.
- **Norm**: porta il picco del campione a 0.95 (circa -0.4 dB), utile quando un file o una registrazione suona troppo basso.
- **Trascinare** sulla forma d'onda un file lo carica; una cartella la carica come kit.

La vista mostra la forma d'onda, le fette, la testina di lettura, gli stati FREEZE e REC e i **marker dei parametri** della modalità attiva:

| Modalità | Marker |
|---|---|
| one-shot | regione suonata, linee **start** ed **end** |
| slice / kit | fetta (o campione) che sta suonando con la parte suonata (Length) e il modo Play se non è fixed, linea **sel** sulla fetta scelta |
| grain | linea **pos**, regione **grain** (durata del grano), regione **spray** (dispersione) |
| wave | regione **window** (la finestra letta dall'oscillatore, con la sua lunghezza in campioni) e linea **pos** |

I marker seguono le manopole e la modulazione.

#### Browser dei campioni: `code/gp_browse.js`

Il bottone **browse** del pannello del sampler apre il browser al posto del pannello; **✕** (o Esc) lo chiude. Il file scelto si carica nel sampler da cui è stato aperto, e il browser resta aperto per provarne subito un altro.

![Browser dei campioni](media/sample_browser.jpg)

| Parte | Cosa fa |
|---|---|
| **Library** | le tue cartelle di campioni, aggiunte con **+ folder**; alt+clic su una cartella al primo livello la toglie dalla Library |
| **Project** | la cartella dei campioni del progetto, `data/samples/` (dove i preset copiano i campioni) |
| **Recent** | gli ultimi 20 file caricati, con la cartella da cui vengono |
| **‹ up** e percorso | sale di una cartella; il percorso mostra dove sei |
| filtro | scrivi con la tastiera per filtrare i nomi; Backspace cancella, Esc azzera |
| lista | cartelle (▸) e file audio (wav, aiff, flac, mp3, m4a) |
| forma d'onda | il file del preview, con durata e mono/stereo |
| **Auto** | se acceso, ogni file selezionato suona subito |
| **▶ / ■** e **vol** | risuona o ferma il preview, volume del preview |
| **Load** | carica il file selezionato nel sampler (anche doppio clic o Invio) |

La **rotellina** del mouse scorre la lista (3 righe per scatto). Tastiera: ↑ ↓ scorrono la lista e fanno sentire il preview, → apre la cartella, ← sale, Invio carica, spazio suona o ferma il preview.

Il preview usa un buffer separato (`gp_prev`) e va al master, in mono: il sampler continua a suonare il suo campione mentre ascolti. Le cartelle della Library, i file recenti e l'ultima cartella aperta sono salvati in `data/browser.json` (non è nel repository: dipende dal computer).

#### Pannello CDP: `code/gp_cdpui.js` e `code/gp_cdp.js`

Il bottone **cdp** del pannello del sampler apre un pannello che trasforma il campione caricato con i programmi di [CDP8](https://github.com/ComposersDesktop/CDP8): sceglie una ricetta, la calcola in pochi secondi e fa sentire il risultato prima di tenerlo. **✕** lo chiude.

![Pannello CDP](media/cdp_panel.jpg)

| Parte | Cosa fa |
|---|---|
| gruppi | **Spectral**, **Waveset**, **Rhythm**, **Grain**, **Scale**, **Hybrid**, **Space** |
| lista | le ricette del gruppo; doppio clic calcola subito |
| descrizione e manopole | fino a 3 parametri per ricetta (trascina in verticale; doppio clic riporta al valore della variante) |
| **sober / unstable / extreme** | tre varianti: valori di partenza, a metà strada o estremi, e parametri fissi (sober) o che si muovono nel tempo (unstable, extreme: file breakpoint con un random walk) |
| **Render** | calcola la ricetta (o la catena); a destra lo stato e il tempo impiegato |
| **×8** | calcola 8 variazioni in una cartella: la prima con i valori delle manopole, le altre con le manopole spostate a caso (±25% del loro intervallo) e un seed diverso. Sotto compaiono 8 riquadri: clic su uno = lo ascolti |
| riga della **catena** | **+** aggiunge la ricetta scelta come passo, con i suoi valori e la sua variante; la ricetta selezionata (riquadro grigio) è sempre l'ultimo passo. Clic su un passo lo toglie, **✕** svuota la catena. Fino a 6 passi: ognuno lavora sul risultato del precedente |
| forma d'onda, **A** / **B** | A fa sentire il campione originale, B il risultato |
| **Keep** | carica il risultato nel sampler; dopo **×8** carica la cartella come **kit** (il sampler passa alla modalità kit, un file per fetta) |
| **Discard** | cancella il risultato (il `.wav` e il suo `.txt`, o la cartella del kit) |

Le 36 ricette:

| Gruppo | Ricette |
|---|---|
| Spectral | Blur, Freeze, Accumulate, Stretch, Shift, Scatter, Trace, Caltrain, Formant rotate, Partials random |
| Waveset | Repeat, Reverse, Omit, Interpolate, Scramble, Splinter, Multiply, Warp |
| Rhythm | Stutter, Repeater, Bounce, Zigzag, Drunk loop, Retime, Iterate (tagli e ripetizioni sul **BPM** del progetto) |
| Grain | Brassage, Wrappage, Grain reverse, Crystal |
| Scale | Tune, Resonator, Accumulate scale (portano il suono sulle note di **Root** e **Notes**) |
| Hybrid | Cross, Vocode, Morph (usano anche il campione dell'altro sampler) |
| Space | Reverb |

I risultati vanno in `data/samples/cdp/` con nomi `<campione>_<ricetta>_<nn>.wav` (con una catena `<campione>_<ricetta1>+<ricetta2>_<nn>.wav`; con ×8 una cartella `<campione>_<ricette>_kit<nn>` con `01.wav` … `08.wav` e `kit.txt`), normalizzati, a 24 bit. Accanto a ogni file c'è un `.txt` con ricetta, variante, seed, BPM, parametri, sorgente e i comandi CDP usati, così ogni suono si può rifare. I risultati compaiono nel browser sotto **Project** e i preset li salvano come gli altri campioni.

Note:
- CDP lavora in mono: il campione viene convertito in mono prima del calcolo.
- **Grain reverse** ha bisogno di un suono con grani separati da silenzi (per esempio una frase ritmica); su un suono continuo risponde "No grains found".
- Le ricette stanno in `data/cdp_recipes.json` (programma, argomenti, parametri con intervallo, valori delle varianti): se ne possono aggiungere senza toccare il codice.
- Con ×8, se CDP rifiuta i valori spostati a caso (succede a volte con Scatter e Splinter), il motore riprova da solo con altri valori.
- Prove da riga di comando: `node code/gp_cdp.js test <in.wav> <ricetta,ricetta|all> [<in2.wav>|-] [0|1|2] [cartella]` (ogni ricetta da sola) e `node code/gp_cdp.js chain <in.wav> <ricetta,ricetta,…> [copie] [0|1|2] [<in2.wav>|-] [cartella]` (catena, anche come kit).

Struttura: il motore audio è un `gen~` (`code/gp_smp.genexpr`) con due voci di lettura per le modalità a testina, 16 grani per granulare e freeze, un oscillatore per la wavetable e la scrittura per la registrazione. Lo script `code/gp_smp.js` traduce note, gate, mod e pannello nei parametri del motore, calcola le fette, carica i kit (con un `buffer~` temporaneo) e gestisce la registrazione.

### Voci

| Traccia | Abstraction | Suono |
|---|---|---|
| 1–2 | `gp.poly~ mono` | synth a 8 voci (MC) con 5 motori (VA, FM, Pluck, Macro, FM6): la nota singola suona sempre sulla stessa voce, come un synth mono con glide; con `chord` > 1 suona accordi |
| 3 | `gp.poly~` | synth **polifonico** a 8 voci (MC): `mc.gen~ gp_synth`, stessi 5 motori; accordi con `chord` |
| 4 | `gp.kick~` | `gen~ gp_kick`: 3 motori (808, 909, FM) |
| 5 | `gp.snare~` | `gen~ gp_snare`: 3 motori (808, 909, Clap) |
| 6 | `gp.hat~` | `gen~ gp_hat`: 3 motori (808, Noise, FM) |
| 7–8 | `gp.smp~ <traccia> <file>` | sampler a 5 modalità (vedi sopra), buffer~ `<traccia>_gpsmp` |

Cosa fa la modulazione di ogni voce lo decidi nella [matrice](#matrice-di-modulazione).

#### Traccia polifonica (MC): `gp.poly~`

Le tre tracce synth usano **MC** (multicanale di Max): un `mc.gen~ gp_synth @chans 8` contiene 8 copie del synth mono, una per voce.

- `code/gp_poly.js` (v8) assegna ogni nota a una voce con `setvalue <voce> note / vel / glen / trig`: sceglie la voce libera da più tempo, così le code di release delle note precedenti continuano a suonare; se sono tutte occupate ruba quella che finisce prima.
- Engine, manopole del pannello Sound, amount della matrice e mod vanno a tutte e 8 le voci: il pannello e il Roto-Control funzionano come per le altre tracce synth.
- Con l'argomento **mono** (tracce 1–2) la nota singola (chord 1) va sempre sulla voce 1: il synth si comporta come un mono, con il glide da una nota all'altra; gli accordi usano le voci libere. Sulla traccia 3 anche le note singole ruotano sulle voci, così le code di release si sovrappongono.
- Le voci sono sommate in mono (`mc.mixdown~ 1`). Il guadagno dopo la somma è 1 sulle tracce 1–2 (stesso livello di prima) e 0.5 sulla traccia 3, per lasciare margine agli accordi: sulle tracce 1–2 con accordi di 3–4 note abbassa il volume.
- Il CV pitch della traccia segue la nota più bassa dell'accordo.

### Pannello Sound e motori

Il modulo **Sound** (al centro, sotto la panoramica) mostra il suono della traccia selezionata, dalla panoramica, dal Launchpad o dal Roto-Control:

- il menu **Engine** sceglie il motore della traccia;
- sotto compaiono le manopole del motore, fino a 14, sette per riga.

Ogni traccia ha il proprio motore e ogni motore tiene i propri valori, anche quando passi a un altro e poi torni. Le tre tracce synth sono indipendenti: puoi avere per esempio due VA e un Pluck. Si parte con **Bass = VA**, **Lead = Macro**, **Poly = Pluck**, e con il primo motore per kick, snare e hihat. Selezionando un sampler (7–8) il modulo mostra il pannello di quel sampler.

Passando il mouse su una manopola compare un tooltip con la spiegazione del parametro.

I motori sono scritti in GenExpr (`code/gp_synth.genexpr`, `gp_kick.genexpr`, `gp_snare.genexpr`, `gp_hat.genexpr`). La tabella dei parametri è in `other/gp_sounds_def.js`.

**Slot FX** (`code/gp_fx.genexpr`): ogni traccia (anche i sampler) ha un effetto dopo la voce, prima del volume, nella riga **FX** in fondo al modulo Sound. Tipi: off, LP ladder, HP, BP, notch (filtri SVF con Amount = frequenza, Shape = risonanza), crush (Amount = bit, Shape = riduzione del sample rate), fold, wrap, drive (Amount = guadagno, Shape = asimmetria o colore). **Mix** dosa il segnale trattato. I preset salvano gli slot FX.

Con gli **effetti a tempo** compaiono una quarta manopola e il menu **Sync**:

| Tipo | Amount | Shape | Quarta manopola | Sync |
|---|---|---|---|---|
| **delay** | **Time** 10–2000 ms (solo con Sync *free*, altrimenti si legge *synced*) | **Feedbk** | **Damp**: ripetizioni più scure | tempo del delay |
| **reverb** | **Decay**, circa 0.25–20 s | **Size** | **Damp**: coda più scura | pre-delay (*free* = nessuno) |
| **comb+** | **Freq** 20–2560 Hz, risuona su tutti gli armonici | **Feedbk** | **Sweep**: profondità, fino a ±1.5 ottave | periodo dello sweep (*free* = 5 s) |
| **comb-** | **Freq**, risuona un'ottava sotto e solo sugli armonici dispari | **Feedbk** | **Sweep** | come comb+ |

Le divisioni vanno da 1/64 a 4 battute, con terzine (T) e puntate (.). Seguono il BPM della patch oppure, con **Clock Ext**, il tempo misurato dal **MIDI clock** in arrivo; la fase dello sweep non riparte con Start. Un tempo più lungo della memoria del delay (circa 10.9 s a 48 kHz) viene dimezzato, sempre in griglia. Gli effetti sono mono, come gli altri slot FX.

#### Synth (tracce 1–3)

![Pannello Sound dei synth: motori VA, FM, Pluck, Macro e FM6, con lo slot FX in fondo](media/sound_synth.png)

Tracce 1–2 mono con le note singole e polifoniche con gli accordi; traccia 3 sempre polifonica. Con **glide** (portamento; con gli accordi e sulla traccia 3 ogni voce scivola dalla sua nota precedente). Le ultime cinque manopole sono uguali per tutti i motori (FM6 non ha Glide):

- **Glide** (0–1000 ms, 0 = spento);
- **Attack** (0.5–2000 ms), **Decay** (5–5000 ms), **Sustain** (0–1), **Release** (5–5000 ms): inviluppo d'ampiezza, aperto per la durata del gate.

La nota della traccia dà l'altezza.

| Motore | Manopole prima di Glide e dell'inviluppo |
|---|---|
| **VA** | Shape (0–1: saw, square, triangle) · Detune (0–50 cent, secondo oscillatore) · Sub (quadra un'ottava sotto) · Noise · Cutoff (30–16k Hz) · Reso · Mode (LP/BP/HP) · F.Env (-1–1 = ±5 ottave di inviluppo sul filtro) · Drive (1–10) |
| **FM** | Algo (1–8) · Ratio 1 … Ratio 4 (0.25–16) · Index (0–10) · I.Env (quanto l'indice segue il suo inviluppo) · I.Decay (5–5000 ms) · Feedback (operatore 4) |
| **Pluck** | Excite (0 burst di rumore, 1 plettro secco) · Color (200–16k Hz) · Damping · Ring (50–10000 ms) · Position (0–0.5) · Detune (0–30 cent, seconda corda) |
| **Macro** | Model (saw, fold, vowel, fm2, sync) · Timbre · Harmonics · Morph (significato secondo il modello, vedi sotto) · Cutoff (30–16k Hz) · Reso |
| **FM6** | Algo (1–28) · Ratio 1 … Ratio 6 (0.25–16) · Index (0–10) · I.Decay (5–20000 ms: lungo = timbro statico) · Feedback (operatore in cima: 3, 4 o 6) |

Algoritmi FM (operatore 1 = portante principale, `>` = modula):

| Algo | Schema |
|---|---|
| 1 | 4 > 3 > 2 > 1 |
| 2 | (4 + 3) > 2 > 1 |
| 3 | 4 > 3 > 1, 2 > 1 |
| 4 | 4 > 3, 2 > 1: due coppie |
| 5 | 4 > 1, 2, 3 |
| 6 | 4 > 3, più 1 e 2 portanti |
| 7 | 2 > 1, più 3 e 4 portanti |
| 8 | additivo: 4 portanti |

Algoritmi FM6: il routing dei 28 algoritmi del [PreenFM2](https://github.com/Ixox/preenfm2) di Xavier Hosxe (GPL v3). Operatore 1 sempre portante; `>` = modula.

| Algo | Operatori | Schema | Portanti |
|---|---|---|---|
| 1 | 3 | 2 > 1, 3 > 1, 3 > 2 | 1 |
| 2 | 3 | 3 > 2, 3 > 1 | 1, 2 |
| 3 | 4 | 3 > 4, 2 > 1, 3 > 1, 4 > 1 | 1 |
| 4 | 4 | 4 > 3, 4 > 2, 3 > 2, 3 > 1 | 1, 2 |
| 5 | 4 | 4 > 3, 3 > 2, 4 > 2, 2 > 1 | 1 |
| 6 | 4 | 4 > 3, 4 > 2, 4 > 1 | 1, 2, 3 |
| 7 | 6 | 4 > 6, 2 > 1, 4 > 3, 6 > 5 | 1, 3, 5 |
| 8 | 6 | 2 > 1, 3 > 1, 4 > 1, 6 > 5 | 1, 5 |
| 9 | 6 | 2 > 1, 3 > 1, 6 > 5 > 4 | 1, 4 |
| 10 | 6 | 2 > 1, 6 > 5 > 4 > 3 | 1, 3 |
| 11 | 6 | 3 > 2 > 1, 6 > 5 > 4 | 1, 4 |
| 12 | 6 | 2 > 1, 4 > 3, 6 > 5: tre coppie | 1, 3, 5 |
| 13 | 6 | 2 > 1, 6 > 5, 4 > 3, 5 > 3 | 1, 3 |
| 14 | 6 | 3 > 2 > 1, 5 > 4, 6 > 4 | 1, 4 |
| 15 | 6 | 2 > 1, 4 > 3, 5 > 3, 6 > 3 | 1, 3 |
| 16 | 6 | 2 > 1, 5 > 4, 6 > 4, 4 > 3 | 1, 3 |
| 17 | 6 | 4 > 3, 6 > 5, 2 > 1, 3 > 1, 5 > 1 | 1 |
| 18 | 6 | 6 > 5 > 4, 2 > 1, 3 > 1, 4 > 1 | 1 |
| 19 | 6 | 3 > 2 > 1, 6 > 4, 6 > 5 | 1, 4, 5 |
| 20 | 6 | 3 > 1, 3 > 2, 5 > 4, 6 > 4 | 1, 2, 4 |
| 21 | 6 | 3 > 1, 3 > 2, 6 > 4, 6 > 5 | 1, 2, 4, 5 |
| 22 | 6 | 2 > 1, 6 > 3, 6 > 4, 6 > 5 | 1, 3, 4, 5 |
| 23 | 6 | 6 > 3, 6 > 4, 6 > 5 | 1, 2, 3, 4, 5 |
| 24 | 6 | 5 > 4 > 3, 2 > 1 | 1, 3, 6 |
| 25 | 6 | 4 > 3, 6 > 5 | 1, 2, 3, 5 |
| 26 | 6 | 5 > 4 > 3 | 1, 2, 3, 6 |
| 27 | 6 | additivo | tutti e 6 |
| 28 | 6 | 6 > 5 | 1, 2, 3, 4, 5 |

Gli archi verso un operatore con numero più alto (3 > 4 nell'algoritmo 3, 4 > 6 nel 7) usano il campione precedente. Index vale per tutti i modulatori e segue sempre il suo inviluppo (I.Decay).

Modelli del motore Macro:

| Model | Timbre | Harmonics | Morph |
|---|---|---|---|
| **saw** (supersaw) | livello delle voci laterali | spread | sub |
| **fold** (wavefolder) | quantità di fold | asimmetria | sinusoide ↔ triangolo |
| **vowel** (formanti) | vocale a-e-i-o-u | spostamento delle formanti | risonanza |
| **fm2** (FM a 2 operatori) | indice | rapporto | feedback |
| **sync** (hard sync) | altezza dello slave | livello del master | saw ↔ square |

#### Drum (tracce 4–6)

![Pannello Sound delle drum: kick, snare e hihat con il motore 808](media/sound_drum.png)

La nota della traccia dà l'altezza (kick e snare, più Tune) o sposta le frequenze (hihat), con riferimento C3 (nota 48, l'ottava 4 di partenza): kick 50 Hz, tono della snare 180 Hz, hihat al valore di Tone.

| Voce | Motore | Manopole |
|---|---|---|
| kick | **808** | Tune (±24 st) · Decay (30–3000 ms) · Punch (1–8× la frequenza all'attacco) · P.Time (2–300 ms) · Click · Tone (100–12k Hz) · Drive (1–10) |
| kick | **909** | Tune · Decay (30–2000 ms) · Punch · P.Time · Noise (attacco di rumore in passa-banda) · N.Decay (2–200 ms) · N.Tone (300–12k Hz) · Tone · Drive |
| kick | **FM** | Tune · Decay · Ratio (0.5–8) · Index (0–10) · I.Decay (2–1000 ms) · Punch · P.Time · Feedback · Drive |
| snare | **808** | Tune (±24 st) · Ratio (1–3, secondo tono) · T.Decay (10–1000 ms) · N.Decay (10–1500 ms) · Mix (tono ↔ rumore) · Color (300–10k Hz) · Snap · Drive |
| snare | **909** | Tune · T.Decay · Punch (1–4) · P.Time (2–200 ms) · N.Decay · N.Tone (1k–12k Hz) · N.Q (0.5–10) · Mix · Snap |
| snare | **Clap** | Tone (500–6k Hz) · Q (0.5–10) · Spread (3–40 ms fra i battiti) · Bursts (1–6) · B.Decay (1–30 ms) · Decay (30–2000 ms, coda) · Mix (battiti ↔ coda) · Drive |
| hihat | **808** | Tone (2k–10k Hz) · Decay (10–1500 ms: corto = chiuso, lungo = aperto) · Reso (0–0.95) · Metal (rumore ↔ sei onde quadre) · Spread (0.5–2) · Attack (0–30 ms) · Drive |
| hihat | **Noise** | Freq (2k–10k Hz) · Q (0.5–10) · Decay · HP (2k–10k Hz) · Attack · Shape (0.5–4, curva del decadimento) · Drive |
| hihat | **FM** | Tone (2k–10k Hz) · Ratio (0.5–4) · Index (0–10) · Feedback · Decay (10–3000 ms) · HP · Attack |

### MIDI: clock esterno e note in uscita (`code/gp_midi.js`)

Nella seconda riga della barra in alto, a destra di Scale:

| Controllo | Cosa fa |
|---|---|
| **Clock** Int / Ext | **Int**: il tempo è il BPM della patch. **Ext**: la patch segue il **MIDI clock** della porta **in** (24 impulsi per quarto, un passo ogni 6): Start riparte da capo e avvia Play, Continue riprende, Stop ferma. Il BPM viene misurato dal clock e mostrato nel numero BPM |
| **in** | porta MIDI da cui arriva il clock (none = nessuna) |
| **MIDI out** | porta MIDI su cui escono le note delle tracce (none = nessuna) |

Accanto a ogni traccia, a destra del volume, l'interruttore **INT / MIDI** sceglie chi suona:

- **INT** (ambra): il motore interno della traccia;
- **MIDI** (azzurro): il motore interno è spento e le note escono dalla porta **MIDI out** sul canale scelto nel menu accanto (**ch 1**–**ch 16**). Il canale resta memorizzato quando torni su INT; all'inizio è il numero della traccia. Sceglierne uno dal menu passa la traccia a MIDI.

**all INT** e **all MIDI**, accanto alla porta, cambiano tutte le tracce insieme. In alto a destra una scritta dice quante tracce sono sul MIDI; se manca la porta diventa rossa (*silent: choose a MIDI out port*) e sono rossi anche gli interruttori su MIDI.

Con MIDI e una porta MIDI out, la traccia manda:

- **note on / off** con la durata del gate (velocity 127 sugli accenti, 89 sugli altri colpi), anche gli accordi e gli arpeggi delle tracce synth;
- la sua **modulazione** come **CC 1** (0–127), solo quando cambia.

**Una traccia su MIDI spegne il suo motore interno** (synth, drum o sampler, e il suo slot FX): non suona più e non pesa sulla CPU, mentre sequencer, uscite CV e MIDI continuano. Nel pannello **Sound** quella traccia appare in **grigio** (manopole, menu e, nel sampler, la forma d'onda) e il titolo diventa *Sound of the selected track · internal sound OFF (MIDI out ch N)*; i controlli restano regolabili e tornano attivi con **INT**. Con l'audio acceso, spegnere i tre synth ha portato Max da circa il 38% al 23% di un core. Più tracce possono usare lo stesso canale. Fermando Play (o chiudendo la patch) le note ancora accese vengono spente.

Modo, porte, interruttori e canali sono salvati in `data/midi.json` (impostazione dello studio, non dei preset, esclusa da git) e tornano all'apertura.

**Con Ableton Live (o Bitwig) sullo stesso PC** serve una porta MIDI virtuale: **loopMIDI** (Tobias Erichsen), installato, con la porta `loopMIDI Port`. Basta una porta sola, usata nei due sensi: Live ci manda il clock, Max ci manda le note.

1. In Live, *Settings → Tempo & MIDI*, Output Ports: `loopMIDI Port` con **Sync** acceso. Input Ports: `loopMIDI Port` con **Track** acceso.
2. In Max: Clock **Ext**, **in** = `loopMIDI Port`, **MIDI out** = `loopMIDI Port`, interruttore su **MIDI** e canale sulle tracce.
3. In Live, su ogni traccia MIDI: *MIDI From* `loopMIDI Port` con il canale della traccia (Ch. 1 …), Monitor **In**, e uno strumento.

Il Play di Live avvia e ferma la patch, che segue il suo tempo. Per restare allineati alla battuta fai partire Live da capo (Stop due volte riporta a 1.1.1): da una posizione a metà Live manda Continue e la patch riprende dal passo in cui si era fermata.

Live e Max non possono usare insieme il driver **ASIO** della Focusrite: aprendo Max dopo Live il console mostra `ad_asio: ASIOSetSampleRate() error` e le voci interne di Max restano mute (il MIDI funziona). Per sentire anche le voci di Max scegli in Max un altro driver (*Options → Audio Status*, per esempio MME o WASAPI) oppure usa solo gli strumenti di Live.

In Live la porta `LPMiniMK3 MIDI (Port 2)` è attiva come **Remote**: è la stessa porta che la patch usa per il Launchpad (`MIDIIN2`/`MIDIOUT2`). Se il Launchpad fa cose strane con Live aperto, spegni Remote su quella porta.

### Uscite CV: `gp.cv~`

Ogni traccia può mandare pitch, gate e mod su un'uscita a scelta della scheda audio, per pilotare moduli Eurorack con un'interfaccia **DC-coupled**. I livelli sono tarati per **Expert Sleepers ES-8 / ES-9** (±10 V: 1.0 in Max = 10 V).

I menu si aprono con il pulsante **CV** accanto alla traccia (che poi diventa *close*); da chiuso il pulsante mostra le uscite in uso, per esempio *CV PG*. Le CV escono sia con INT sia con MIDI.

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
| `code/gp_synth.genexpr`, `gp_kick.genexpr`, `gp_snare.genexpr`, `gp_hat.genexpr` | motori di synth e drum sintetiche, 3–5 per voce (inseriti in `patchers/gp_synth.gendsp`, …) |
| `code/gp_fx.genexpr` | slot FX per traccia: filtri, crush, fold, wrap, drive, delay, reverb, comb (inserito in `patchers/gp_fx.gendsp`) |
| `code/gp_midi.js` | MIDI con l'esterno (v8): clock esterno (Int / Ext) e note in uscita per traccia; scelte in `data/midi.json` |
| `code/gp_poly.js` | allocatore di voci delle tracce synth `gp.poly~` (v8, MC) |
| `code/gp_harmony.js` | fascia Harmony (v8ui): insiemi, Home / Away, battute e opzioni |
| `code/gp_phase.js` | phasing (v8): scambia le manopole del modulo Rhythm quando la traccia selezionata è una copia |
| `code/gp_sound.js` | pannello Sound (v8): mostra il menu Engine e le manopole della traccia selezionata |
| `other/gp_sounds_def.js` | tabella dei motori: parametri, intervalli, valori iniziali, scala della modulazione, tooltip |
| `code/gp_smp.js`, `code/gp_smpview.js` | controllo del sampler (v8) e vista della forma d'onda (v8ui) |
| `code/gp_browse.js` | browser dei campioni dei sampler con preview (v8ui) |
| `code/gp_cdpui.js`, `code/gp_cdp.js` | pannello CDP dei sampler (v8ui) e motore che lancia i programmi CDP8 (`node.script`) |
| `data/cdp_recipes.json` | ricette del pannello CDP |
| `other/genera_patch.js` | generatore delle `.maxpat` e dei `.gendsp` |
| `other/test/phasing_test.js` | prova del motore fuori da Max: `node other/test/phasing_test.js [motore vecchio]` |
| `other/test/harmony_test.js` | prova fuori da Max degli accordi da insiemi e della vista Harmony |
| `other/mockup_accordi.html` | le tre proposte di interfaccia per gli accordi da insiemi (scelta: A, Harmony strip) |
| `other/mockup_phasing.html` | le tre proposte di interfaccia per il phasing (scelta: C, In place) |
| `other/genera_schema_launchpad.js` | generatore dello schema del Launchpad (`media/launchpad_mappatura.svg`) |
| `other/genera_roto_setup.js` | generatore del setup del Roto-Control (`data/roto_setup.json`, da importare in ROTO-SETUP) |
| `other/genera_schema_roto.js` | generatore dello schema del Roto-Control (`media/roto_mappatura.svg`) |
| `media/` | immagini della documentazione: interfaccia della patch (`patch_ui.png`), pannello Sound dei synth e delle drum (`sound_synth.png`, `sound_drum.png`), schemi del Launchpad e del Roto-Control |
| `data/` | setup del Roto-Control (`roto_setup.json`, più `roto_setup_originale.json`, quello precedente a un banco); banco dei preset in `presets/` (`gp_presets.json`); campioni dei preset in `samples/`, risultati del pannello CDP in `samples/cdp/`; ricette CDP in `cdp_recipes.json` |
| `externals/` | `cdp/`: copia locale dei programmi CDP8 usati dal pannello CDP (esclusa da git; su un PC nuovo va copiata a mano insieme al progetto, o basta CDP8 installato in `D:/Musica Elettronica/Strumenti/CDP8`) |
| `Cex_GenPerf_001_PROGETTO.md` | note di progetto: architettura dettagliata e tabella dei parametri |

## Rigenerare le patch

```
node other/genera_patch.js
```

Lo script **sovrascrive** le `.maxpat` e i `.gendsp` in `patchers/`: il codice dei motori `gen~` (sampler, synth e drum) si modifica nei `.genexpr` in `code/`, poi si rigenera. I parametri dei motori di synth e drum stanno in `other/gp_sounds_def.js`: lo script li usa per i `Param` dei `gen~` (marcatori `@PARAMS` e `@EFF` nei `.genexpr`), per le manopole del pannello Sound e per la tabella delle destinazioni in `code/gp_engine.js` (fra `// <SOUNDS>` e `// </SOUNDS>`). Se modifichi una patch a mano in Max, riporta prima le modifiche nello script.

`autoorganize` è disattivato nel `.maxproj`: con l'opzione attiva Max sposterebbe `README.md` in `other/` e lo script in `code/`.

## Roadmap

- [x] Sync con Ableton Live: MIDI clock esterno (Clock Ext), con Start / Stop e tempo
- [x] Preset dei parametri (16 slot, `data/presets/`)
- [x] Uscita MIDI verso Live: note e mod (CC 1) per traccia, con interruttore INT / MIDI e canale
- [x] Campioni preparati con CDP8 per i sampler (pannello CDP: 36 ricette, Keep nel sampler, salvati nei preset)
- [x] Accordi sui tre synth (`chord`, anche dal Roto-Control)
- [x] CDP: catene di ricette e "Render ×8" per preparare un kit
- [x] Idee da PreenFM2 (Xavier Hosxe, GPL v3): sorgente di modulazione **steps** (step sequencer a 16 passi), **arpeggiatore** per gli accordi dei synth, **slot FX** per traccia (filtri e distorsioni), motore **FM6** a 6 operatori con 28 algoritmi
- [x] **Phasing** alla Steve Reich: una traccia copia le note di un'altra e slitta di qualche passo ogni N giri, fino a riallinearsi (idea da Allen, *Advanced Music Theory*, cap. 12)
- [x] **Accordi non per terze**: `chord` costruito anche da insiemi come (014), (016) e (0247), con un insieme "casa" e uno "lontano" per creare tensione senza tonalità (Allen, cap. 10)

## Controller hardware

La patch funziona anche solo col mouse. Questi due controller sono facoltativi: Launchpad Mini MK3 per pattern, mute e solo; Roto-Control per i parametri della traccia selezionata.

### Launchpad Mini MK3: `code/gp_launchpad.js`

Il Launchpad Novation Mini MK3 è un controller del sequencer. La griglia mostra i pattern in tempo reale con i colori del pannello, e i pad selezionano e modificano le tracce.

![Mappatura del Launchpad Mini MK3: viste Pattern, Edit, Harmony e Phase](media/launchpad_mappatura.svg)

Le quattro viste si aprono con due tasti in alto: **Pattern** (di nuovo = Harmony) ed **Edit** (di nuovo = Phase). Lo schema mostra uno stato di esempio.

#### Collegamento

1. Collega il Launchpad via USB **prima** di aprire il progetto.
2. Apri `Cex_GenPerf_001.maxproj`. La patch mette il Launchpad in modalità Programmer e accende la griglia.
3. Se la griglia resta spenta, o se hai ricollegato il Launchpad a patch aperta, premi **init** in basso a destra.
4. Chiudendo la patch, il Launchpad torna alla **configurazione di fabbrica**: tutti i LED si spengono e il controller passa dalla modalità Programmer alla modalità Live (quella che usano i DAW). Lo fa un `closebang` che manda il messaggio `release` a `gp_launchpad.js`.

La patch usa la **seconda** interfaccia USB del Launchpad: `MIDIIN2 (LPMiniMK3 MIDI)` e `MIDIOUT2 (LPMiniMK3 MIDI)`. Devono essere attive in *Options → MIDI Setup*. La prima interfaccia (`LPMiniMK3 MIDI`) serve ai DAW e resta libera, per esempio per Ableton Live.

#### Colonna destra: selezione, mute e solo

La colonna destra di tasti tondi funziona allo stesso modo in tutte le viste.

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
| 3 **Pattern** | passa alla vista Pattern (bianco = vista attiva) · premuto di nuovo: vista Harmony (ambra) |
| 4 **Edit** | passa alla vista Edit · premuto di nuovo: vista Phase (ambra) |
| 5 **Solo** | da tenere premuto: la colonna destra mette in solo le tracce |
| 6 **<** | Pattern: pagina precedente · altre viste: traccia precedente |
| 7 **>** | Pattern: pagina successiva · altre viste: traccia successiva |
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

#### Vista Harmony

Si apre premendo **Pattern** quando sei già in Pattern (premuto ancora, torna a Pattern). Regola la fascia [Harmony](#harmony-accordi-da-insiemi).

| Riga | Funzione | Pad |
|---|---|---|
| 1–3 | Home set | i 24 insiemi, nell'ordine delle frecce (bianco = attuale) |
| 4–6 | Away set | come sopra, in verde |
| 7 | opzioni | 1–3 **Open** · **Mirror** · **In scale** · **Twins**; 6–8 thirds / sets sulle tracce synth 1–3 (acceso = sets) |
| 8 | cambio | 1–4 **Home** · 5–8 **Away** (a mezza luce = arriva alla prossima battuta) |

#### Vista Phase

Si apre premendo **Edit** quando sei già in Edit (premuto ancora, torna a Edit). Regola il [phasing](#phasing) della traccia selezionata.

| Riga | Funzione | Pad |
|---|---|---|
| 1 | source | tracce 1–8: premi quella da seguire (bianco = attuale, spento = non valida); premi quella attuale per spegnere il phasing |
| 2 | every | 1 · 2 · 3 · 4 · 6 · 8 · 12 · 16 |
| 3 | slip | -4 · -3 · -2 · -1 · +1 · +2 · +3 · +4 |
| 4–7 | offset | 0–31, fino alla lunghezza dell'originale (bianco = attuale) |
| 8 | comandi | **Hold** · **Resync** · **Stop at 0** |

Nella vista Edit di una copia restano accese solo le righe che usa: prob % e octave.

#### Note tecniche

| Cosa | Messaggio (Programmer's Reference Manual Novation) |
|---|---|
| modalità Programmer | `F0 00 20 29 02 0D 0E 01 F7` (all'avvio e con **init**) |
| ritorno alla configurazione di fabbrica | LED 11–99 a `0 0 0`, poi modalità Live `F0 00 20 29 02 0D 0E 00 F7` (alla chiusura della patch) |
| LED RGB | `F0 00 20 29 02 0D 03 (03 <indice> <r> <g> <b>)… F7`, valori 0–127 |
| pad 8×8 | Note On 11–88 (riga 1 in basso, velocity 0 al rilascio) |
| colonna destra | CC 19–89 |
| riga in alto | CC 91–98 · logo = indice 99 |

I LED vengono aggiornati solo quando cambiano. Lo schema `media/launchpad_mappatura.svg` si rigenera con `node other/genera_schema_launchpad.js`: prende le luci da `gp_launchpad.js` e segnala i pad senza scritta. Le tabelle qui sopra si aggiornano a mano.

### Roto-Control: `code/gp_roto.js`

Il **Melbourne Instruments Roto-Control** controlla la traccia selezionata con le sue 8 manopole motorizzate. Gli 8 pulsanti selezionano le tracce. Lavora in **MIDI mode** con CC a 7 bit, in entrambe le direzioni: quando cambi traccia o pagina, oppure muovi un controllo col mouse o col Launchpad, le manopole si spostano da sole sul valore nuovo.

![Mappatura del Roto-Control: manopole per pagina e pulsanti = tracce](media/roto_mappatura.svg)

In modo MIDI il display del Roto-Control mostra i nomi fissi del setup (Snd 1, Snd 2…): il Roto-Control in questo modo non accetta nomi mandati dalla patch. I **nomi veri** delle 8 manopole sono nella riga **Roto-Control** in fondo alla patch, accanto ai CC. Seguono la traccia selezionata, la pagina, il motore del pannello Sound e la modalità del sampler (es. sound 1 sul synth VA: Shape · Detune · Sub …; sul kick 808: Tune · Decay · Punch …; sul sampler in slice: Slice · Length · Attack · Release · Tune).

#### Configurazione in ROTO-SETUP

Il setup MIDI di fabbrica del Roto-Control non va bene: ha assegnata solo la manopola 1 (CC 0, canale 1). Il setup per la patch è pronto in `data/roto_setup.json` e si carica una volta sola con l'app **ROTO-SETUP** (Melbourne Instruments, provata con la versione 4.0.0), con il Roto-Control collegato via USB:

1. Il Roto-Control deve essere in modalità **MIDI** (si cambia col tasto **MODE**). In ROTO-SETUP, in alto a sinistra, deve comparire **MIDI** con il setup in uso (es. **SETUP 01**).
2. **File > Import**, scegli `data/roto_setup.json` e conferma la sovrascrittura del setup. ROTO-SETUP lo scrive direttamente sul Roto-Control.
3. Chiudi ROTO-SETUP prima di aprire la patch.

Il file lo crea `node other/genera_roto_setup.js`. Il setup usa i **4 banchi** di controlli del Roto-Control (1-8, 9-16, 17-24, 25-32) come le 4 pagine della patch; ogni banco ha gli stessi CC su un canale diverso:

| Banco (frecce < >) | Pagina | Canale | Manopole (nomi sul display) | Pulsanti |
|---|---|---|---|---|
| 1-8 | rhythm | 16 | CC 70–77: Steps · Hits · Rotate · Prob · Div · Gate · Octave · Range | CC 80–87: Trk 1 … Trk 8 |
| 9-16 | sound 1 | 15 | CC 70–77: Snd 1 … Snd 8 | CC 80–87 |
| 17-24 | sound 2 | 14 | CC 70–77: Snd 9 … Snd 14 · Loop · Lock/Chd (chord sulle tracce synth 1–3, lock sulle altre) | CC 80–87 |
| 25-32 | mod | 13 | CC 70–77: Amt 1 … Amt 5 · Source · Rate · Volume | CC 80–87 |

Manopole: knob 0–127, coarse. Pulsanti: push 0/127. Se preferisci altri valori, cambiali nella riga **Roto-Control** in fondo alla patch: **ch** è il canale del banco 1 (i banchi 2–4 usano i tre canali sotto), **knobs CC** il CC della manopola 1, **buttons CC** il CC del pulsante 1. Poi metti gli stessi valori nelle costanti di `other/genera_roto_setup.js`, rigenera il setup e reimportalo. La patch usa le porte MIDI `Roto-Control`. Il setup a un solo banco usato prima è in `data/roto_setup_originale.json`.

Le **pagine** si scelgono con le **frecce < >** del Roto-Control, che cambiano banco. La patch riconosce la pagina dal canale appena giri una manopola o premi un pulsante, e la mostra nella riga Roto-Control. Le pagine valgono per la traccia selezionata:

| Pagina | Manopole 1–8 |
|---|---|
| **rhythm** | steps · hits · rotate · prob % · div · gate % · octave · range |
| **rhythm**, traccia in phasing | source · every · slip · prob % · offset · gate % · octave · (libera). Il display mostra ancora i nomi fissi; quelli veri sono nella riga Roto-Control della patch |
| **sound 1** | manopole 1–8 del pannello Sound (motore della traccia); sampler = A, B, C, D, Tune |
| **sound 2** | manopole 9–14 del pannello Sound · loop · lock; sulle tracce synth 1–3 la manopola 8 è **chord** al posto di lock (lock dei synth resta sul pannello e sul Launchpad) |
| **mod** | amount degli slot 1–5 della matrice · sorgente · rate · volume della traccia |

La patch manda i valori di tutte e 4 le pagine, ognuna sul suo canale, così quando cambi banco le manopole vanno subito sul valore giusto. Le manopole senza parametro restano a zero. Lo script non ha una tabella dei controlli: li trova per nome nella patch (`varname`) e ne legge intervallo, curva e tipo dagli attributi `_parameter_*`. Quando giri una manopola imposta il controllo, che manda il valore al motore come un clic del mouse. Ogni 40 ms rilegge i controlli delle 4 pagine e rimanda il CC solo se il valore è cambiato. Nelle pagine sound le manopole seguono il motore: cambiando Engine passano ai parametri del nuovo motore. Per 300 ms dopo un tuo movimento non rimanda nulla a quella manopola, così il motore non le fa resistenza. Alla chiusura della patch i LED dei pulsanti si spengono.

## Licenza

Cex_GenPerf_001 è software libero, distribuito con la **GNU General Public License versione 3** (vedi [LICENSE](LICENSE)): puoi usarlo, modificarlo e ridistribuirlo, e le versioni modificate che distribuisci devono restare sotto la stessa licenza. Alcune parti nascono da [PreenFM2](https://github.com/Ixox/preenfm2) di Xavier Hosxe (GPL v3); i programmi CDP8 usati dal pannello CDP hanno la loro licenza (LGPL 2.1).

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
- **07/12/2026**: tracce synth e drum con **motori a scelta** per traccia: synth VA, FM (4 operatori, 8 algoritmi), Pluck (Karplus-Strong) e Macro (5 modelli), mono con glide e inviluppo ADSR; kick 808 / 909 / FM, snare 808 / 909 / Clap, hihat 808 / Noise / FM. Un unico pannello **Sound** (menu Engine e fino a 14 manopole) sostituisce il pannello Drum; nella matrice di modulazione le destinazioni sono le manopole del motore scelto; Roto-Control con due pagine **sound 1** e **sound 2**. Partenza: Bass VA, Lead Macro, Arp Pluck. Verificato in Max: compilazione senza errori, pannello che segue traccia e motore, menu della matrice che seguono il motore. Da verificare: il suono di ogni motore a orecchio e le pagine sound sul Roto-Control.
- **07/12/2026**: README: screenshot del pannello Sound per i quattro motori synth e per kick, snare e hihat.
- **07/12/2026**: la traccia 3 (Arp) diventa **Poly synth**: voce polifonica `gp.poly~` a 8 voci con MC (`mc.gen~ gp_synth`, stessi 4 motori, allocatore `code/gp_poly.js`); nuovo parametro **chord** (1–4 note per colpo, per terze della scala) nel gruppo Melody. Verificato in Max: console pulita, audio della traccia 3, accordi di 4 note distribuiti a rotazione sulle voci 1–8. Da verificare a orecchio: livello e suono degli accordi.
- **07/12/2026**: Roto-Control: le pagine (rhythm, sound 1, sound 2, mod) si scelgono con le **frecce < >** del controller. Il setup `data/roto_setup.json` (da `other/genera_roto_setup.js`, importato con ROTO-SETUP) usa i 4 banchi di controlli, uno per pagina, sui canali 16–13 con nomi sul display che dicono la funzione (Steps, Hits, Snd 1, Amt 1…); `gp_roto.js` riconosce la pagina dal canale e manda il feedback a tutti i banchi. Verificato in Max e sul Roto-Control: console pulita, frecce che cambiano pagina, manopole e pulsanti nei 4 banchi.
- **07/12/2026**: README: le sezioni del Launchpad e del Roto-Control sono raccolte in **Controller hardware**, dopo la Roadmap.
- **07/12/2026**: README: la cronologia è spostata in fondo al file, dopo i controller hardware.
- **07/12/2026**: cerchio del dettaglio più grande (occupa tutto il riquadro, punti e numeri più grandi); l'anteprima della modulazione passa nel pannello Modulation, sopra la matrice. Verificato in Max: console pulita, cerchio e forma dell'LFO. Lo screenshot dell'interfaccia non è ancora aggiornato.
- **07/12/2026**: nuovo layout a **tre moduli** (Rhythm, Sound, Modulation), come le pagine del Roto-Control: la panoramica occupa tutta la larghezza con volumi e uscite CV a destra; il modulo Rhythm riunisce cerchio, manopole di ritmo e melodia e tastiera; il modulo Sound mostra il motore (7 manopole per riga) o il pannello del sampler della traccia selezionata; il modulo Modulation ha anteprima e matrice più larghe. Nuovi screenshot dell'interfaccia e del pannello Sound. Verificato in Max: console pulita, modulo Sound che passa da motore a sampler A / B con la selezione.
- **08/12/2026**: **preset** a 16 slot nella barra in alto (`code/gp_preset.js`): salvano sequencer (parametri, matrice, melodia del registro Turing, scala), motori e manopole delle tracce 1–6, sampler con il contenuto del buffer, volumi e BPM, nel banco `data/presets/gp_presets.json`. Verificato in Max: store e recall di sequencer, motore, scala e sampler, banco ricaricato dopo la riapertura, console pulita.
- **08/12/2026**: preset con il progetto aperto dal percorso di rete: i `.wav` dei sampler non venivano scritti (`jsoundfile_writefloats: could not create output stream`). Ora `gp_smp.js` scrive e rilegge da sé i propri `.wav` (32 bit float), e prima di ogni store il banco viene riletto dal disco, così due copie aperte della patch non si cancellano gli slot a vicenda. Verificato in Max aprendo il progetto sia da `X:` sia da `\\CexStation\WorkAI`: store e recall senza errori.
- **08/12/2026**: i preset copiano i campioni dei sampler nella cartella del progetto `data/samples/` (il file originale se non è stato modificato, altrimenti il buffer in un `.wav`) e al recall li rileggono da lì; la lettura dei `.wav` da script accetta anche PCM 16/24/32 bit. Verificato in Max: copia di `snare.aiff` e `cym.aiff`, normalize → `snare.wav`, nessun duplicato salvando di nuovo, recall di entrambi gli slot, console pulita.
- **08/12/2026**: **browser dei campioni** (`code/gp_browse.js`) al posto di replace: sorgenti Library, Project e Recent, filtro da tastiera, preview automatico su un buffer separato, caricamento con doppio clic, Load o Invio. Verificato in Max: navigazione con mouse e frecce, filtro, preview con forma d'onda, caricamento nel sampler A, Recent e Project aggiornati, copia del file in `data/samples/` salvando un preset, console pulita.
- **08/12/2026**: browser: niente più "dictwrap: file not found" in console quando `data/browser.json` non esiste ancora (prima cartella non ancora aggiunta). Verificato in Max: console pulita.
- **08/12/2026**: **pannello CDP** dei sampler (bottone **cdp**): 36 ricette CDP8 in 7 gruppi, varianti sober / unstable / extreme, confronto A/B, Keep e Discard; risultati in `data/samples/cdp/` con il log dei comandi. Motore in `code/gp_cdp.js` (`node.script`), ricette in `data/cdp_recipes.json`. Verificato in Max: Blur, Stutter, Cross con l'altro sampler, Tune sulla scala, varianti, A/B, Keep e Discard; da riga di comando tutte le ricette con le tre varianti su un pad lungo e su un rullante di 0.47 s (Grain reverse vuole un suono a grani). Sostituisce l'external `cdp.distort~`, tolto.
- **08/12/2026**: copia locale dei programmi CDP8 in `externals/cdp/` (28 `.exe` usati dalle ricette, DLL e licenza; esclusa da git): il pannello CDP la usa prima dell'installazione in `D:\Musica Elettronica\Strumenti\CDP8`, così il progetto copiato su un altro PC Windows funziona anche senza CDP installato.
- **08/12/2026**: Roto-Control: sulla traccia 3 (synth polifonico) la manopola 8 della pagina sound 2 controlla **chord** al posto di lock; sulle altre tracce resta lock. Il nome sul display diventa `Lock/Chd`: per vederlo reimporta `data/roto_setup.json` in ROTO-SETUP (la mappatura funziona anche senza reimportare). Schema `media/roto_mappatura.svg` aggiornato.
- **08/12/2026**: volumi delle 8 tracce e Master partono da **-6 dB** (prima -12 dB). I preset salvati prima mantengono i volumi che avevano.
- **08/12/2026**: anche i synth delle tracce **1 e 2** possono suonare **accordi** con `chord`: usano la voce polifonica `gp.poly~` in modalità `mono` (con chord 1 suonano come prima, mono con glide). Sul Roto-Control la manopola 8 della pagina sound 2 è chord su tutte e tre le tracce synth. Verificato in Max: console pulita, accordi sulle tracce 1–2, glide con chord 1, livello degli accordi e chord sulla manopola 8 del Roto-Control.
- **08/12/2026**: verificati i campioni elaborati con il pannello CDP (render, Keep nel sampler, uso nella patch); roadmap aggiornata.
- **08/12/2026**: pannello CDP, **catene** di ricette (**+** aggiunge un passo, fino a 6) e **×8**: 8 variazioni in una cartella da caricare come **kit** con Keep, con l'anteprima di ogni file. Verificato in Max: catena Blur › Stutter, ×8 con ascolto dei singoli file, Keep come kit (8 campioni nel sampler A), Discard del kit. Da riga di comando ×8 su tutte le 36 ricette (Grain reverse a parte).
- **08/12/2026**: bottone **New** accanto al titolo per ripartire da capo (tracce, suoni, sampler, volumi, scala e BPM come all'apertura; i preset salvati restano); nel browser dei campioni la **rotellina** del mouse scorre la lista. Verificato in Max: New dopo aver cambiato pattern, mute, Root, Scale, motore e modalità del sampler riporta tutto all'inizio; rotellina a 3 righe per scatto.
- **08/12/2026**: sampler: in slice e kit la manopola A sceglie la fetta (**Slice** / **Sample**) e il nuovo selettore **Play** (fixed, step, note, random) decide quale fetta suona ogni nota; Load, Kit, Norm e CDP in una barra di bottoni sopra la forma d'onda; **New** spostato nella barra dei preset, con conferma (Sure?). I preset salvano anche Play. Verificato in Max: barra dentro il pannello, fixed (sempre la fetta della manopola), step (la fetta segue il passo), random, New con Sure? che si spegne dopo 2 s e doppio clic che riporta tutto all'inizio, console pulita.
- **08/12/2026**: Roto-Control: la riga Roto-Control della patch mostra i nomi veri delle 8 manopole della pagina corrente (per synth, drum e sampler, con il motore e la modalità scelti), visto che il display in modo MIDI ha solo i nomi fissi del setup; lo schema del Roto-Control ha le righe del sampler per ogni modalità. Ricontrollate le pagine: rhythm, sound 1/2 e mod mappano i controlli giusti. Verificato in Max: synth VA, kick 808, sampler one-shot e slice, sound 2 con Loop/Chord e Loop/Lock, mod con Source e Rate, console pulita.
- **08/12/2026**: provato con **Max 9.2.2**: il progetto si apre senza errori, il pannello CDP fa il render. Se un render fallisce, l'errore completo (con lo stack) finisce in `data/cdp_tmp/last_error.txt`.
- **08/12/2026**: idee dal **PreenFM2** e repository sotto **GPL v3** (file `LICENSE`, sezione [Licenza](#licenza)). Nuova sorgente di modulazione **steps** (16 passi disegnati a mano nell'anteprima, con playhead), **arpeggiatore** `arp` per le tracce synth (6 modi), **slot FX** per ogni traccia (8 tipi fra filtri e distorsioni, `code/gp_fx.genexpr`), quinto motore synth **FM6** (6 operatori, 28 algoritmi con il routing del PreenFM2). Verificato in Max: editor degli steps e playhead, arp e chord impostati, riga FX su synth e sampler, FM6 con il pannello a 14 manopole e Algo 1–28, compilazione dei gen~ e console pulita in play. Provati a orecchio (09/12/2026): FM6, arp e FX.
- **09/12/2026**: **MIDI** con l'esterno (`code/gp_midi.js`): **Clock** Int / Ext per seguire il MIDI clock di Ableton Live, Bitwig o Renoise (Start, Continue, Stop, tempo misurato) e note in uscita per traccia (menu **Ch**, porta **MIDI out**), con la mod come CC 1; scelte salvate in `data/midi.json`. Verificato in Max: console pulita, menu delle porte con none, note sul Microsoft GS Wavetable Synth dalla traccia 1 sul canale 1, in Ext il sequencer si ferma senza clock, scelte riscritte nel file. Clock e note verificati anche con un test in Node (24 impulsi per quarto = 4 passi, Start/Stop, BPM 120, note on/off e CC).
- **09/12/2026**: README: nuove immagini dell'interfaccia (`media/patch_ui.png`, con New, Clock / in / MIDI out, menu Ch, arp e slot FX) e del pannello Sound dei synth (`media/sound_synth.png`, con FM6 e la riga FX).
- **09/12/2026**: provato con **Ableton Live 12** tramite loopMIDI (una porta, `loopMIDI Port`): Max segue Play, Stop e tempo di Live (120 e 100 BPM), le note della traccia 1 suonano Drift su una traccia MIDI di Live (canale 1). Il BPM misurato ora è stabile: media su 48 impulsi e isteresi (prima oscillava fra 120 e 121). Note sul driver ASIO condiviso e sulla porta 2 del Launchpad nella sezione MIDI.
- **09/12/2026**: le tracce con un canale MIDI (menu **Ch**) spengono il loro motore interno e lo slot FX (parametro `active` nei `gen~`): meno CPU (circa 38% → 23% di un core con i tre synth sul MIDI). Il pannello Sound di quelle tracce diventa grigio, con la scritta *internal sound OFF*. Verificato in Max: grigio al cambio di canale e alla riapertura, colori di nuovo con Ch off, console pulita.
- **29/12/2026**: nuova sezione delle uscite accanto alle tracce: interruttore **INT / MIDI** con canale memorizzato, **all INT** / **all MIDI**, avviso quando manca la porta MIDI out, menu CV **P** / **G** / **M** dietro il pulsante **CV**. I `data/midi.json` di prima restano validi. Verificato con un test in Node (stati, riapertura, note off, posizioni dei controlli); da provare in Max. Le immagini dell'interfaccia sono ancora quelle di prima.
- **29/12/2026**: slot FX: **delay**, **reverb**, **comb+** e **comb-** con sync al BPM o al MIDI clock (`fx<t>_c`, `fx<t>_sync`, salvati nei preset). Verificati fuori da Max eseguendo il codice in Node (tempi degli echi, decadimento, risonanze, stabilità con feedback al massimo); compilazione e suono da provare in Max.
- **29/12/2026**: i parametri dello slot FX sono destinazioni della matrice di modulazione (Amount, Shape, Mix, Damp / Sweep, Sync). Cambiando Engine gli slot su Seq e FX non si spostano più su un'altra destinazione. I preset di prima restano validi. Verificato in Node, da provare in Max.
- **30/12/2026**: **phasing** (tasto P, source, every, slip, offset, Hold, Resync, Stop at 0), vista Phase del Launchpad, pagina rhythm del Roto-Control. Con il phasing spento il motore dà gli stessi messaggi di prima. Verificato in Node e in Max con clic veri; Provato poi dall'utente: funziona tutto.
- **30/12/2026**: **accordi da insiemi** (thirds / sets), **fascia Harmony** con Home e Away al posto delle righe di aiuto, vista Harmony del Launchpad. Il pulsante init del Launchpad è ora in basso a destra. Con thirds il motore dà gli stessi messaggi di prima. Verificato in Node e in Max con clic veri; Provato poi dall'utente: funziona tutto.
- **30/12/2026**: schema del Launchpad rifatto con tutte e quattro le viste (Pattern, Edit, Harmony, Phase); le luci vengono dallo script e ogni pad è controllato in simulazione.
- **30/12/2026**: **insiemi gemelli**: quattro insiemi di cinque note in fondo alla lista (24 in tutto) e tasto **Twins** nella fascia Harmony e sul Launchpad. I preset vecchi restano validi. Provato in simulazione, in Max e dall'utente.
