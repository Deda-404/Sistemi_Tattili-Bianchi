# Verifica progressiva

PDF di 230 pagine, A4. Inizio dei capitoli: A p. 5, B 26, C 71, D 102, E 132, F 160, G 178, H 193; glossario 216, indice delle formule 219. 352 equazioni numerate e 200 figure. Compilazione con il modulo Python typst 0.15.2.

## Controlli del ciclo D–H

Le verifiche numeriche riguardano gli esempi indicati, non tutte le formule dei capitoli.

- D. Soluzione chiusa sull'ellissoide su 9661 casi casuali, errore massimo 2,3 × 10⁻⁶. Prove ITS in copia isolata: 17 superate e 4 fallite (`test_fingertip_pose`).
- E. Laboratorio del 10 novembre su dati sintetici: `compute_divergence` restituisce 4 invece di 2; `draw_sparse_divergence` usa u+v. Interfaccia grafica non eseguita.
- F. Ricalcolati legge di potenza, Pt100 (R(500)=281 Ω), ponte (178 contro 199 mV), termistore, KDE, confusione 106/120 e RMSE. Laboratorio del 23 novembre rielaborato con script separato, senza ROS 2, su `video_prova.mp4`: 127 marcatori, passo 20 px, V ai fotogrammi 11/21/31/41 pari a 0,89/6,4/13,7/21,4. La taratura quadratica predefinita dà 3,0/169/767/1882 mm, valori impossibili; la legge di potenza 0,81/2,8/4,4/5,8 mm. In `tactip_3.mp4` si rilevano solo 17 cerchi. Lo script non è incluso nel repository.
- G. Nyquist (K<6, margine di guadagno 15,56 dB, margine di fase 90°, ritardo massimo 1,57 s), esempio di contatto, Llewellyn, conversione H↔h. Il canale ritardato ideale non è passivo (approfondimento).
- H. Tabella a una porta di cinque campioni, ritardo del canale (−8 mJ), parete virtuale (0,5 mJ). Codice TDPC del capitolo eseguito sui quattro stati a due porte, coerente con la tabella. SUS ricalcolato dalle medie: 85,0; media pesata 85,2. Laboratorio del 14 dicembre non eseguito su hardware: nel repository mancano codice e dati.

Controllo visivo delle pagine di D e H sul PDF finale o sulla versione precedente alle sole correzioni di ritaglio. Per E–G il controllo visivo è avvenuto durante la stesura.

## Incongruenze delle fonti e dubbi aperti

Nessuna è stata corretta in silenzio. Sono dubbi da confermare con il docente, salvo dove il testo dimostra il risultato.

| File, pagine originali | Punto dubbio |
|---|---|
| 02-01, 20 | Totale diverso dalla somma a p. 33 |
| 02-01, 27 | Confronto con p. 33 aperto |
| 02-01, 33 | Unità di conteggio e aree non specificate |
| 02-01, 34 | Confrontare con p. 62 a parità di stimolo |
| 02-01, 41 | Differenze degli estremi in linea |
| 02-01, 58 | SSIM o trasformazione non precisata |
| 02-01, 62 | Range diversi da p. 34, criteri non uniformati |
| 02-02, 69 | La forma lineare della slide trascura il quadrato |
| 02-02, 92 | La slide non definisce la base percentuale |
| 02-03, 125 | Titolo errato, non invertente |
| 02-03, 126, 127 | Titolo errato |
| 02-03, 128 | Titolo errato confermato dal guadagno |
| 02-03, 131 | Riga 7, due coefficienti 14,60 contro 14,591794 |
| 02-03, 132 | Croci senza legenda, valori ricavati dagli angoli |
| 02-03, 134 | Corretta la lettura del segno in bozza |
| 02-03, 143 | Titolo REF 550 diverso dallo schema |
| 02-03, 149 | Traccia VBR− verso IN+ e ramo aperto, collegamento reale non desumibile |
| 02-03, 151 | Il simbolo R cambia significato |
| 02-03, 157 | Retroazioni disegnate incomplete, alimentazioni e riferimenti fisici non specificati |
| 02-03, 165 | I 20 bit in condizioni favorevoli non sono garantiti a 2 kS/s |
| 02-04, 188 | Kp>1 non vale in generale se definito come rapporto effettivo |
| 02-04, 214 | i=3,5 sulla slide, non chiarito se includa la posizione intermedia nel caso a tre griglie |
| 03, 10 | L'intersezione nulla da sola è insufficiente |
| 03b, 278 | Verso risolto con i prodotti scalari dell'appendice 2 |
| 03b, 327, 328, 329 | Cinque equazioni per sette incognite |
| 04-02, 90 | Divergenza scritta come ∇·n invece di ∇·Φ |
| 04-02, 91 | Ordine delle curve CASR opposto alla disuguaglianza; etichetta S2 ripetuta |
| 04-02, 96 | Legenda con S5 da verificare |
| 04-02, 103 | Due elenchi di requisiti identici |
| 04-02, 122, 123 | Didascalie dei colori dei guanti scambiate |
| 04-03, 187 | “Tre volte per 20 oggetti” non spiega le 111 prese |
| 05, 27 | Segno di D−D0 diverso da p. 12 |
| 05, 30 | Cinque posizioni A–E contro “tre” dichiarate; corsa del grafico diversa da 4 mm |
| 05, 31 | Curva di taratura diversa dal codice 07a |
| 06, 25 | Intervallo esteso del tipo B incoerente |
| 06, 37 | Parentesi del partitore di Wheatstone da verificare |
| 06, 39 | Cambio di polarità del ponte |
| 06, 41 | ΔR(500) letto ≈200 Ω contro ≈181 Ω calcolati |
| 08, 11 | Impedenza scritta Z=F/X, altrove F/V |
| 08, 46 | Valori di K in legenda sono numeratori |
| 08, 65 | “Scala di forza equivalente” ambigua |
| 08, 68 | Testo sulle due forze uguali da chiarire |
| 08, 88 | Ordine del prodotto matriciale diverso dalla derivazione |
| 08, 109 | “Robustly stable” più forte di quanto provato |
| 09, 3 | Verso della potenza in figura incoerente con la disuguaglianza |
| 09, 42 | Tabella usa W(n−1); caso S=0 non coperto |
| 09, 59 | Frase troncata |
| 09, 63 | Percentuali di prevalenza non verificate |
| 09, 82 | Segno e riferimento del vincolo virtuale diversi da p. 86 |
| 09, 84 | Accuratezza 0,963 dalla matrice contro 0,954 dichiarata |
| 09, 86 | ε non definito; v=0 e d=c non specificati |
| 09, 95 | Unità di σ e P non dichiarate |
| 09, 96 | “−3 dB a 3 Hz” incompatibile col grafico |
| 09, 100 | Estremi delle soglie non assegnati |
| 09, 102 | Test statistico non dichiarato |
| 09, 106 | Quantizzazione descritta come ritardo di integrazione |

Altri punti senza pagina univoca: in 05 il testo parla di media e deviazione standard ma i grafici sono boxplot; «Lukas-Kanade»; in 06 «Pt90Rh13» (attesa Pt87Rh13), tipo B Pt80Rh20 contro Pt70Rh30 standard; in 07 isteresi dello ionogel «<2 °C» contro circa 1 °C letto. In 04-01 i codici di laboratorio mostrano il fattore 2 sulla divergenza.

---

# Verifiche del ciclo precedente (A–C e § 4.1–4.3)

Quanto segue è conservato dal ciclo precedente. I numeri di pagina del PDF, i conteggi parziali e i punti di ripresa citati si riferiscono alla versione di allora.

## Riscontri di A

- In 02-01 pp. 20, 27, 33 i totali 12000 e 20000 divergono. La somma presuppone cinque dita e insiemi disgiunti omogenei. Mancano definizioni comuni per preferirne uno. La scala fino a 140 afferenze/cm² e il massimo 500+ di p. 34 non sono stati fusi. Le bande della tabella di p. 34 e le indicazioni di sensibilità nella figura di p. 62 sono trascritte separatamente.
- P. 58 indica un riferimento 0,7 rispetto all'immagine a riposo. Non permette di convertirlo in forza o di precisare la trasformazione della SSIM. P. 62 letta anche con ingrandimento, incluse frequenze, sonde, campi e densità.
- Otto esempi numerici individuabili in A per argomento, senza ricontare il ripasso o le varianti dello stesso problema. Pressione integrata (p. 6), creste (8–9), gamma (14), carico (15), doppia scala (16), errore (17), due cicli (18–19), primo ordine (20). Ricalcolo Python su dati e operazioni espliciti del capitolo. Ottenuti 2 N, 40 Hz a 60°, 73,9794 dB con soglia 2 mV, rapporto 0,990099, 610 psi, scarti percentuali 1,2 / 1,1 / 0,2 / 0,1 e linearità 0,8. Per 10 ms risultano 21,972 ms, 39,120 ms e 15,915 Hz.
- Gli inventari sono progressivi. In A sono ricostruite o sviluppate le relazioni pressione, creste, sensibilità, carico, scale, errore riportato all'ingresso, taratura, isteresi, gradino, tempi, banda e serraggio. Plenottica e gamma partono da definizioni. Il conteggio delle derivazioni dell'intero corso richiede ancora il confronto B–H.

## Riscontri di B

- §§ 2.1–2.2, pp. 25–31 del PDF controllate. Due esempi numerici principali. La griglia da 120 Ω a 1000 µm/m dà nel modello a volume costante 0,24012 Ω di variazione, contro 0,24 Ω al primo ordine. Il ricalcolo dai potenziali dei nodi a 5 V restituisce 2,4975025 mV, 5 mV e 10 mV. Errore del quarto pari allo 0,1% sul valore esatto.
- Controllati segni delle maglie, bilanciamento, limite di piccola deformazione, numerazione dei rami e impaginazione delle frazioni. Le pp. 77 e 78 ripetono lo stesso pannello e scambiano 2 e 4 rispetto alle pp. 71–76. Nella verifica del circuito si devono cambiare i denominatori. L'espressione lineare rimane invariata.
- § 2.3 confrontato con le pp. 79–92, incluse le formule nelle immagini e i nodi del ponte disteso. Controllo visivo del PDF alle pp. 31–36. Verificata la posizione della presa di misura, sul terzo filo a p. 86 e sul secondo a p. 88. I fili di eccitazione di p. 91 introducono un fattore comune di scala. Le pp. 84–91 richiedono attenzione alla polarità del voltmetro, ricavata imponendo il segno positivo del ramo 1.
- Quattro esempi numerici aggiunti. Riscontro Python delle differenze termiche (75 µV), dei cavi a due e tre fili (819,67 e 413,22 µV nei due casi di deriva, zero a tre fili identici, attenuazione 0,991736), del ponte remoto (4,91803 V e 9,83607 mV) e del parallelo da 1 GΩ (scarto relativo in modulo 1,20 × 10⁻⁷). L'incertezza d'installazione di p. 92 non è stata trasformata in una deviazione standard.
- § 2.4, pp. 36–42 del PDF, confronto con le pp. 93–113 inclusi i montaggi e le viste del tubo. Corretto l'asse di flessione della bozza in accordo con Mfx nelle espressioni delle pp. 98–106. Esplicitato il ruolo della posizione nelle flessioni sui due assi. Ispezione visiva e correzione della sovrapposizione fra valore numerico e numero della formula di forza.
- Due esempi numerici principali. Confrontate le otto somme delle griglie con le formule ridotte in 24 combinazioni di a, b, t in {0, 1} e ν in {0, 0,3, 1} con aritmetica razionale Python, 192 corrispondenze. Il valore 1 per ν serve al solo controllo algebrico. Con a=200, b=50, t=30 µm/m e ν=0,30 si trovano 280, 250, 325, 400, 520, 100, 130 e 200 µm/m.
- Tubo. Area 206,63637 mm² e forza 31 711,04 N con 748,6 µm/m, come a p. 113. Con la precisione piena si trovano 31 712,86 N. L'inversa esatta del ponte per griglie lineari dà invece 31 729,95 N e i due partitori confermano 10,0000 mV. Non costituisce una rettifica del modello lineare della lezione.
- § 2.5 controllato alle pp. 43–48. Verificata la scala dello spettro di p. 116 e le maglie evidenziate alle pp. 125–128. In tutte e quattro il titolo è errato. Il circuito, il segno positivo del guadagno e il confronto con p. 124 concordano sul non invertente. Eliminato un residuo del titolo nel ritaglio del circuito.
- Sette casi numerici nel § 2.5. Alias a 40 Hz per 1960 Hz a 2 kHz (massimo scarto su 2000 campioni 2,1 × 10⁻¹²), scala ideale 200, diagonale con carico da 1 kΩ (89,29%), corrente di 20 mA del buffer, guadagni −4 e 5, contributo del modo comune 4,995 mV con 60,013 dB di reiezione, amplificatore da strumentazione con 0,210 V differenziali in uscita e 2,710 V con riferimento traslato. Riscontri indipendenti sui campioni, carico, corrente, reiezione e potenziali interni.
- § 2.6 verificato con le pp. 131–138, controllo visivo alle pp. 49–54 del PDF e in dettaglio sulle frazioni dell'ordine minimo. Corretta una voce duplicata dell'indice rilevata dal controllo di sequenza. La p. 131 dà il quadrato del modulo. A p. 134 anche GB ha il segno meno, verificato con ingrandimento. La bozza gli attribuiva un numeratore positivo. Le croci sul diagramma di p. 132 sono prive di legenda. Si sono usati i cerchi identificabili dalla costruzione matematica.
- Ricostruiti i polinomi degli ordini 1–8 con prodotti di fattori complessi. Verificato il modulo alle pulsazioni normalizzate 0, 0,5, 1, 2 e 10 per ciascun ordine con errore relativo inferiore a 10⁻¹⁰. Alla riga 7 di p. 131 i coefficienti centrali calcolati sono 14,591794 contro 14,60 riportato. Tre esempi numerici, con riscontro Python. Ordine minimo 4, taglio ammissibile 59,2002–63,2463 Hz e attenuazioni 0,9081 e 41,8306 dB con 60 Hz. Sovraelongazione 4,3214%. A 100 Hz con capacità di scala da 100 nF si ottengono 15,9155 kΩ, 212,132 nF e 47,1405 nF.
- § 2.7, ispezione delle pp. 55–61 e ingrandimento delle connessioni delle pp. 149, 151 e 157. La linea da VBR− risulta collegata a IN+ nel disegno di p. 149. Usiamo la polarità di p. 154 e una ricostruzione vettoriale della rete. A p. 157 mancano connessioni di uscita e retroazione. Le soluzioni matematiche seguono le pp. 134 e 156. Restano aperte la realizzazione effettiva e la gestione del livello di 2,5 V sulla scheda. Entrambe le pagine classificate da chiarire.
- Un progetto numerico continuo in otto passaggi (sensibilità, corrente, disaccoppiamento, misura raziometrica, EMI, amplificazione, componenti e risposta in frequenza). Riscontro Python delle impedenze, dei due modi per 100 e 160 Ω per ramo, del guadagno 87,9565, delle capacità della cascata e della risposta complessa. Il valore 75,8 kHz usa 100 Ω per ramo o 200 Ω sull'anello e 10,5 nF. Il quarto ordine dà modulo 0,99805 e fase −77,96° a 50 Hz. La dicitura REF 550 è incoerente con REF5050 nel circuito e nel testo.
- §§ 2.8–2.10, controllo visivo delle pp. 62–69. Nove domande proposte con risposte e approfondimento aggiuntivo sulla torsione a partire da Mt di p. 96. La risposta di due coppie di griglie a ±45° è ricostruita nel testo, non attribuita alla slide.
- Sei esempi principali di chiusura. Rete ADC (tagli differenziali 5,305 e 1,530 kHz), sovracampionamento per 4 (6,02 dB per rumore piatto), parola C00000 (−2,5 V), bilancio ideale (146,26 dB, circa 131,2 dB per l'escursione effettiva), passaggio da 50 N a 737833 conteggi per una portata ipotetica di 100 N, albero in torsione (397,89 µV a 10 N m). Riscontro numerico Python su rete, codici, gamma e torsione. Controllato il periodo di 500 µs a 2 kS/s. Non sono state simulate né misurate le prestazioni dell'ADS1220 reale.
- Fin qui 89 gruppi numerati con riscontro puntuale, inclusi definizioni e approfondimenti, e 71 figure usate nei primi due capitoli. Al termine di B i rimanenti 78 gruppi della bozza sono ancora da riesaminare. B occupa 45 pagine per conservare le derivazioni, le letture dei circuiti e i controlli numerici.

## Riscontri di C

- § 3.1, pp. 70–74 del PDF. Confrontate le sei righe della matrice 6 × 8 con p. 172 e le direzioni delle otto letture con p. 171. Distinte calibrazione e risposta diretta. Il disaccoppiamento incompleto di p. 170 non impone da solo più di sei uscite. Verificato con un controesempio algebrico. Per p. 174 la condizione che conserva la trasformazione è la posa relativa costante.
- Due esempi numerici. Somma e differenza delle forze 6 N e 4 N a 4 cm (10 N e 0,08 N m) e cambio simultaneo di polo e base (10 N lungo y e momento −2, 0, 1 N m). Verifica Python di andata e ritorno con quattro rotazioni intorno a z, tre bracci e tre torsori, 36 prove entro 10⁻¹² sulle componenti in unità SI. Inclusi braccio nullo e coppia pura.
- § 3.2, pp. 74–80, incluse le figure 75–77 e le voci aggiornate degli indici. Corrette parentesi finite a pedice nelle disuguaglianze e ricontrollate con ingrandimento. Distinte l'inversione nominale dei dati fisici perturbati e la perturbazione della matrice invertita. Verificati entrambi i limiti in 1000 prove numeriche (NumPy, seme 42, 200 matrici casuali per ciascun ordine da 2 a 6, N_C εc inferiore a 0,99).
- Tre esempi principali. Due ponti in millivolt (1,50 e 0,50), due perturbazioni con la stessa matrice (Kp=0,01 e 100), matrici di p. 195 con condizionamento 1 e 1,729748. Il secondo esempio smentisce l'inferenza di p. 188 se Kp è il rapporto effettivo di p. 185. La minimizzazione riguarda la maggiorazione. Verificati anche i valori singolari 129,72077, 90,28521 e 74,99402 della seconda matrice.
- § 3.3, pp. 80–89 e relativi indici controllati nel PDF. Riletti 02-04 pp. 197–205 e, separatamente, tutte le 22 pagine di 03b degli utili. Distinti il proiettore, l'inversa sinistra e l'errore di carico. Controllo NumPy con seme 2026 su 100 matrici 8 × 6, per ciascuna una combinazione casuale e la trasposta. Verificati idempotenza e annullamento del residuo da parte di M. Per la trasposta controllate anche pseudoinversa e identità pitagorica.
- Quattro esempi principali. Letture duplicate con costi 0,0018 e 0,0036, taratura a cinque punti, R² negativo su dati separati (−4), interpolazione a 3,5 (10,953125). Ricalcolo NumPy della stima e dei costi, retta 0,144 + 0,0998 x, residui 6, −3, −2, −11 e 10 mV, R² = 0,99989158 e controllo indipendente con polinomio interpolante di quarto grado. Alle pp. 8–10 degli utili corretto il cappello sul dato nelle derivate. A p. 20 precisato il massimo dei flessi e verificato il controesempio x⁴. Il confronto della nota con E rimane da effettuare.
- § 3.4, confronto individuale anche delle slide di 03 con sole immagini. Controllo grafico alle pp. 89–93. Allineati i punti della figura 88 con la retta dei segnali ideali. A pp. 8–11 di 03 l'intersezione nulla non prova l'ortogonalità. Conservato e ampliato il controesempio, dimostrata l'ipotesi per la trasposta e ricavato un limite per una combinazione obliqua. Separati i troncamenti al primo ordine dalle stime senza troncamenti e dalla stima diretta per taratura coerente.
- Tre esempi principali. Rapporto √2 contro N_M=1, tabella con tre condizionamenti, aggiunta di un canale con esito √2 o √5. Controllo NumPy dei valori e di 600 casi perturbati con seme 167. Per ciascuna dimensione 3 × 2, 8 × 6, 10 × 4 testate 100 matrici con combinazione casuale e con la trasposta. Verificati Gv per la proiezione obliqua, le due maggiorazioni finite dei prodotti e quella della soluzione. Nei 300 casi LS verificati anche Gv ≤ N_M, N_MC=N_C² e il limite diretto. Sono test di coerenza numerica, distinti dalle dimostrazioni.
- §§ 3.5–3.6, controllo delle pp. 94–100, delle voci corrispondenti negli indici e della separazione tra le dieci domande proposte. Integrate le quattro pagine di 03a degli utili, distinte dalle 84 dei fondamentali di C. Controllo ingrandito delle pp. 214–215. La dicitura i=3,5 non scioglie il dubbio sul caso generale. Applicati i vincoli a entrambe le sedi x3,x4 del caso minimale in accordo con la matrice di p. 215 e la nota 03a.
- Un progetto numerico in sei passaggi. Controllo indipendente con NumPy delle larghezze 8, 8,5, 10, 12, 12,5 e 14 mm. Per la scelta 10 mm risultano 68 MPa, 0,32 mm, minimo 5 µm/m, griglie a 41,6667 mm dalla punta. Le letture 85 e 35 µm/m danno 600 N e 5 N. Spostando la seconda sede di 5 mm si ottengono 85 e 32 µm/m e, con i vecchi parametri, 585 N e 5,3 N. Altre 500 prove algebriche con seme 213 su bracci diversi per l'inversa e sulle posizioni isotrope per N_C=1, senza imporre la fattibilità meccanica nei casi casuali.
- A–C comprendono 173 gruppi di equazioni con riscontro puntuale, 92 figure e otto tabelle. Per C sono 84 gruppi, 21 figure, due tabelle e 13 esempi numerici principali. I 66 gruppi successivi conservano le voci della bozza in attesa di esame.

## Riscontri di D

- § 4.1, pp. 101–108 e indici controllati. Corretto il ritaglio del cilindro e conservata la terna inferiore. La figura del guscio richiama quella di A. Verificati con ingrandimento il cono della p. 230, i segni dei tre blocchi di p. 232 e le terne di p. 237. A p. 236 la mappa molti a uno si intende come proiezione delle coppie sull'intero dominio, distinguendola dall'inversione statica esatta solo sulle coppie compatibili.
- Cinque esempi numerici principali. Limite di Coulomb con semiangolo 26,565°, presa simmetrica con serraggio minimo 8,2462 N e limite di peso 14,6969 N, prova di potenza 0,40 W, proiezione di due vettori di coppia su 5 N ed errore di momento 0,020 N m. Controllo NumPy su 73 orientamenti della presa per quattro compressioni incluse quelle nulle, 292 bilanci del torsore entro 10⁻¹². Rango sei per la terna di contatti non allineati e cinque nel test collineare. Su 73 Jacobiani casuali 9 × 11 con seme 226 verificate potenza e proiezione del residuo di coppia nel nucleo.

- § 4.2, 03b pp. 244–260. Verificati braccio sul sensore monoassiale e amplificazione dell'errore, due zone di pressione con torsione e variante adesiva, semispazio e limiti angolari. Confronto con Bicchi et al., pp. 5–6, 21–23 e 29 del PDF. Recuperato il bordo sinistro del disegno di p. 259 dalla figura 2 del lavoro. Controllate pp. 108–114 e indici.
- Su 500 insiemi di 20 forze con seme 244 controllati centro di pressione, momento e trasporto sulla retta di azione entro 10⁻¹². Per la sezione circolare confrontate 5000 direzioni per ciascuno dei quattro coefficienti di attrito 0,25, 0,5, 1 e 1,5. Si tratta di verifiche geometriche ideali, senza dati sperimentali sulla deformazione.
- § 4.3, 03b pp. 261–279. Da dieci a quattro equazioni, invariante, tre esempi (misura compatibile, asse esterno con varianti tangente e secante, due ingressi sul toro), sufficienza inclusi i piani di supporto comuni, necessità esplicitata per la frontiera completa di un corpo regolare. La freccia p della p. 278 è discorde dai segni dei due prodotti scalari. Usato il verso c → c′ dell'appendice 2, eq. 24. Controllate pp. 115–119 e indici, eliminata traccia verde sopra la figura.
- Semina 261, 5000 carichi compressivi sulla sfera inclusi 500 con torsione nulla. Identità u=ξ fᵀn e invarianza per cambio di polo con errore assoluto massimo inferiore a 6 × 10⁻¹⁴ in N² mm. Per i tre momenti 60, 40 e 32 N mm risultano z² pari a −125, 0 e 36 mm². Sul toro si ottengono due momenti identici di 6 N mm lungo z.
## Lettura dei registri

- [Copertura](copertura.csv) conserva i campi della bozza. `stato`, `seconda_lettura`, `esempi_sezione` e `dubbi_sezione` sono storici. Leggere `lettura_individuale` e `confronto_inverso` per il nuovo ciclo. Le annotazioni individuali riportano scelte di integrazione, esempi e limiti. Un campo vuoto nelle righe ancora aperte non esclude contenuti.
- [Equazioni](equazioni.csv) indicizza gruppi numerati. A indica una derivazione della fonte, B una ricostruzione, C un approfondimento e D un risultato assunto o una definizione. Le relazioni in linea possono essere discusse nelle note. I rinvii tematici in attesa di controllo non certificano la provenienza di una singola formula.
- [Figure](figure.csv) comprende anche le immagini discusse solo a parole. I prefissi rimandano ai fondamentali salvo indicazione esplicita degli utili. I riferimenti di pagina e i numeri delle formule provengono dalla posizione degli elementi in Typst. Nessuno stato scientifico è dedotto dalle coordinate.
- [Materiali complementari](complementi.csv) conserva la distinzione tra censimento, consultazione ed esecuzione. Le prove storiche sotto riportate non sono nuove esecuzioni.

Compilazione dalla directory della dispensa con `typst compile main.typ Dispensa_Bianchi.pdf`. Per la prova binaria è stato usato il modulo Python typst 0.15.2 con `ignore_system_fonts=True` e `timestamp=1797991912`, anche sull'archivio estratto. ZIP con cartella radice Dispensa_Bianchi e PDF distribuito separatamente. La verifica geometrica delle coordinate è distinta dall'ispezione visiva.

---

**Da qui in poi dati storici della bozza iniziale.** Numeri di pagina, versioni, conteggi e istruzioni di ripresa che seguono si riferiscono esclusivamente a 00ff431. Per riprendere usare [lo stato corrente](stato_avanzamento.md).

### Archivio della bozza 00ff431

**Base esaminata** — [0720ef57445766e3190862e1748d89c647575931](https://github.com/Deda-404/Sistemi_Tattili-Bianchi/tree/0720ef57445766e3190862e1748d89c647575931). Il ramo `main` consultato coincide con la revisione indicata nella traccia. Gli originali rimangono nella posizione iniziale.

**Stato** — Gli otto capitoli sono redatti e compilati. La verifica analitica è parziale. Le due letture in tavole ridotte permettono di controllare la successione dei temi e di individuare figure, esempi e varianti. Per 234 pagine è registrato anche un confronto mirato a dimensioni maggiori. Rimane da verificare puntualmente la corrispondenza di ogni formula secondaria, valore, didascalia e conclusione con il testo. Anche nelle pagine con riscontro mirato il controllo riguarda i singoli elementi esaminati. In assenza di audio o trascrizioni non si possono ricostruire interventi orali.

### Come usare i file

- [Dispensa_Bianchi.pdf](Dispensa_Bianchi.pdf) contiene i capitoli A–H alle pp. 4–51, i glossari alle pp. 52–53, le istruzioni e le letture a p. 54 e l’indice delle formule alle pp. 55–56. L’indice iniziale e le voci delle formule sono navigabili.
- [copertura.csv](copertura.csv) collega ciascuna pagina alla sezione e alla pagina iniziale nel PDF compilato. Per risalire alla fonte dalla dispensa, filtrare per `paragrafo`, quindi per `tema` o etichetta della formula. Il nome del file e gli intervalli si trovano sotto il titolo della sezione.
- [complementi.csv](complementi.csv) censisce a parte 101 file degli utili e 19 degli approfondimenti, incluse guide, risorse e copie. La colonna `uso` distingue il censimento dalla consultazione e dalle prove eseguite. I rinvii sono ai paragrafi della dispensa.

I percorsi delle fonti nei due CSV sono relativi alla radice del repository. I CSV usano UTF-8, separatore virgola e campi tra virgolette quando necessario. Importare `stampata_rilevata` e `paragrafo` come testo per conservare zeri e punti.

### Controlli sulle fonti

Letti il README principale, i tre README delle raccolte, `Calendario_Lezioni.pdf` pp. 1–3, `Suggerimenti_Prof.png` e la presentazione 01, compresa p. 14. Il calendario documenta 57 ore, di cui 9 di esercitazione. Le corrispondenze tra singole pagine e blocchi sono editoriali. Nessun PDF fondamentale mancante o ridotto a puntatore.

| Blocco | PDF per prefisso | Originali | Locali | Viste e ricontrollate in tavola | Di cui con riscontro mirato |
|---|---|---|---|---:|---:|
| A | 01 | 1–14 | 1–14 | 14 | 4 |
| A | 02-01 | 1–63 | 1–63 | 63 | 22 |
| B | 02-02 | 64–117 | 1–54 | 54 | 21 |
| B | 02-03 | 118–166 | 1–49 | 49 | 12 |
| C | 02-04 | 167–225 | 1–59 | 59 | 9 |
| C | 03 | 1–25 | 1–25 | 25 | 6 |
| D | 03b | 226–333 | 1–108 | 108 | 39 |
| E | 04-01 | 1–79 | 1–79 | 79 | 10 |
| E | 04-02 | 80–142 | 1–63 | 63 | 11 |
| E | 04-03 | 143–205 | 1–63 | 63 | 14 |
| F | 05 | 1–35 | 1–35 | 35 | 8 |
| F | 06 | 1–47 | 1–47 | 47 | 9 |
| F | 07 | 1–21 | 1–21 | 21 | 7 |
| G | 08 | 1–112 | 1–112 | 112 | 27 |
| H | 09 | 1–141 | 1–141 | 141 | 35 |
| **Totale** | **15** | | | **933** | **234** |

Nel blocco C si passa da 02-04 p. 212 (locale 46) alle 25 pagine di 03 e si ritorna a 02-04 p. 213 (locale 47). Il file 03b dei fondamentali riguarda il contatto. Il file 03b degli utili riguarda la regressione.

| Verifica | Esito |
|---|---|
| Censimento prima della stesura | 933 chiavi distinte per percorso e pagina locale |
| Prima lettura visiva | 933 pagine renderizzate, incluse quelle grafiche |
| Collocazione | 921 pagine in sintesi tematiche e 12 di inquadramento motivato |
| Secondo passaggio | 933 confronti tematici in tavola, di cui 234 con riscontro mirato e 699 con solo confronto tematico |
| Verifica strutturale | 933 associazioni a sezione e fonte nel PDF compilato |
| Numeri stampati | 87 candidati ricavati dallo strato testuale nei margini, conservati separatamente |

La pagina originale è la prima del segmento più la pagina locale meno uno. Il campo del numero stampato rimane vuoto se manca un dato estraibile secondo il criterio usato. I numeri ai margini possono essere ripetuti o appartenere a una figura. Non sono stati usati per calcolare gli intervalli.

Le colonne delle formule associano, nello stesso ordine, etichetta Typst, numero e pagina della relazione **correlata al tema**. Una cella vuota ammette relazioni in linea o contenuti qualitativi. `figura_estratta` indica un ritaglio da quella pagina. La mensola proviene invece da 03a degli utili, p. 1. Esempi e dubbi sono riportati a livello di sezione, anche sulle righe in cui il singolo esempio non compare. Una prosecuzione conserva il tema indicato. L’identità visiva delle ripetizioni è valutata alla risoluzione di confronto.

### Prove riproducibili

1. **Calibrazione, § 4.7.** Eseguito `03e_Calibrazione/main_completo.py` con i due CSV del corso e grafica non interattiva. Sui 31 campioni si trovano intercetta −22,3024 N, pendenza −9,660312 × 10⁻⁷ N/conteggio e R² = 0,998843. Sui quattro oggetti di validazione l’errore medio è 0,0445 N e la radice dell’errore quadratico medio è 0,0622 N.
2. **ITS, § 4.7.** In una copia isolata del pacchetto `03f_ITS/its`, sostituito lo scheletro con `its_solver_completo.py` ed eseguito il solo `tests/test_its.py` con pytest. Superati 13 test su 17. Le quattro varianti di `test_fingertip_pose` per sfera, ellissoide, cilindro e piano si fermano alla riga 42 per l’argomento `orientation` non accettato. Manca anche `displacement` nella firma. I test non arrivano alla stima della posa. Nessun intervento sui file di partenza.
3. **Flusso ottico, § 5.12.** Eseguite le funzioni di 04a su una coppia sintetica di immagini 64 × 64 descritta a p. 31. Per la traslazione orizzontale di un pixel si trova al centro 1 con LK e circa 0,7074 con HS. Su un campo con componenti uguali alle coordinate, la divergenza calcolata dalla funzione densa vale 4 al centro contro 2 analitico. Il testo ricostruisce il fattore di scala e distingue la visualizzazione sparsa.
4. **Immagini tattili, § 6.10.** Confrontati esercizio e soluzione di 07a a livello di codice. Nessuna esecuzione ROS 2. Nessun intervallo video usato per dedurre misure.
5. **Sessione finale, § 8.11.** Il registro attesta l’attività del 14 dicembre. Mancano nella raccolta un programma dedicato e tracciati delle porte. La tabella di controllo è un esercizio calcolato, senza prove su hardware.

Per le letture facoltative si sono usati il dettaglio di composizione a p. 1 di 07a e, dopo `09d_Notes.docx`, il passo evidenziato in 09c a p. 3 fisica, 743 stampata. `08a_Refs.docx` è un elenco bibliografico. Le note matematiche sulla realtà positiva sono invece il PDF 08a degli utili.

### Punti da ricontrollare sulle fonti

| Pagine originali | Controllo e limite |
|---|---|
| 02-01, 20, 27, 33 | I conteggi delle afferenze non consentono di stabilire se le popolazioni siano confrontabili. |
| 02-03, 124–128, 131–134, 139–158 | Confrontare titolo e morsetto del non invertente, modulo e modulo quadro di Butterworth, sigle REF 550 e REF5050. Le verifiche sono nei §§ 2.5–2.7. |
| 03, 7–14 | L’intersezione nulla non implica ortogonalità. Il § 3.4 esplicita una condizione sufficiente e un controesempio. |
| 03b, 326 | Cinque equazioni mostrate per sette componenti di stato. Da chiarire come siano parametrizzate le deformazioni. |
| 04-01, 48, 53 e 04-02, 91 | Verificare il fattore di discretizzazione e l’ordine delle curve CASR rispetto alla disuguaglianza scritta. |
| 04-03, 147–205 | Applicazioni integrate. Svolgimento puntuale in aula non documentato. A p. 187 le ripetizioni dichiarate non spiegano da sole il totale di 111 prese. |
| 05, 12, 27, 30–31 | Segno della differenza di densità e curva di taratura diversi dal codice di 07a. Conteggio delle posizioni non uniforme. |
| 06, 25, 37 e 39 | Per il tipo B l’intervallo esteso stampato 100–820 °C non contiene quello normale 600–1650 °C. Verificare anche la parentesi del partitore e il cambio di polarità. |
| 08, 88, 94, 110 | L’ordine dei fattori conta nel caso matriciale. Cambiano anche le variabili indipendenti tra le due forme ibride. |
| 09, 42, 82, 86, 96, 100 | Verificare il caso di uguaglianza, il segno del vincolo, la conversione fra Hz e rad/s e l’assegnazione degli estremi delle soglie. |

**Punto di ripresa per la revisione analitica** — Prima riga senza riscontro mirato, file 01, locale 1, § 1.1. Per i contenuti tecnici iniziare da 01, locale 3. Filtrare `seconda_lettura` su `confronto tematico in tavola`, procedere in ordine di blocco e confrontare a piena risoluzione formule, valori e legende con il paragrafo. Per le righe già ingrandite restano da controllare gli elementi secondari. In senso inverso partire dalla prima equazione a p. 4 e usare le etichette del CSV insieme alle righe di provenienza. Per le ambiguità non risolte dalle fonti occorre un riscontro didattico.

### Compilazione e controllo dell’archivio

Dalla cartella `Dispensa_Bianchi`, anche dopo l’estrazione dello ZIP, con Typst 0.14.2 eseguire

```sh
typst compile main.typ Dispensa_Bianchi.pdf
```

La compilazione usa percorsi relativi e i caratteri distribuiti con Typst. Nessun pacchetto esterno. Per il confronto binario locale è stato fissato `SOURCE_DATE_EPOCH=1797991912`, timestamp del commit di base. Lo ZIP contiene i sorgenti, i ritagli e i registri. Il PDF è distribuito separatamente.

Verificati formato A4, impaginazione in tavole, presenza dei 21 ritagli, richiami delle 95 equazioni e destinazioni dei 639 collegamenti interni, comprese le destinazioni nominate. Il controllo dei margini usa le coordinate del testo estratto. Sono stati corretti gli spezzamenti della tabella del § 8.8 e dei comandi del laboratorio. I controlli strutturali non certificano la correttezza scientifica di ogni passaggio.
