# Appunti fondamentali

**Appunti fondamentali** · [Appunti utili](../Appunti_Utili/README.md) · [Appunti di approfondimento](../Appunti_Approfondimento/README.md)

Studia in ordine dal 01 al 09. Il file 02 copre più settimane. Inserisci il 03 durante la progettazione ottima e continua con 03b per il contatto. Le date indicano gli argomenti del registro, con una ripartizione orientativa tra i due PDF di telerobotica.

I numeri seguono il registro. I riferimenti di pagina indicano la posizione nel PDF originale, contando anche la copertina.

| Ordine | Lezioni 2026 | Materiale | Come usarlo |
|---|---|---|---|
| 01 | 21 set | [Tactile Systems for Robotics_Intro.pdf](./01_Tactile%20Systems%20for%20Robotics_Intro.pdf) | Inquadra il corso e leggi le modalità di esame a p. 14. Passa poi alle basi biologiche nel file 02-01. |
| 02 | 21 set–13 ott | Force Sensing · [pp. 1–63](./02-01_Force_Sensing_pp001-063.pdf) · [pp. 64–117](./02-02_Force_Sensing_pp064-117.pdf) · [pp. 118–166](./02-03_Force_Sensing_pp118-166.pdf) · [pp. 167–225](./02-04_Force_Sensing_pp167-225.pdf) | Studia le quattro sezioni in sequenza. Alla progettazione dei sensori ridondanti passa al file 03. Per il contatto continua con 03b. |
| 03 | 12–13 ott | [Optimal_Desing_redundant sensors_case_Additional_Slides.pdf](./03_Optimal_Desing_redundant%20sensors_case_Additional_Slides.pdf) | Confronta sensori minimali e ridondanti. Ricostruisci le forze con i minimi quadrati e spiega il condizionamento. Riprendi le pp. 213–225 di 02-04 per la realizzazione minimale. |
| 03b | 13–26 ott | [Contatto e ITS, pp. 226–333](./03b_Force_Sensing_pp226-333.pdf) | Riprendi la parte I. Dai modelli di contatto passa al centroide, alla soluzione su ellissoide e al laboratorio del 26 ottobre. |
| 04 | 27 ott–10 nov | Extrinsic Tactile Sensors · [pp. 1–79](./04-01_Extrinsic_Tactile_Sensors_pp001-079.pdf) · [pp. 80–142](./04-02_Extrinsic_Tactile_Sensors_pp080-142.pdf) · [pp. 143–205](./04-03_Extrinsic_Tactile_Sensors_pp143-205.pdf) | Confronta GelSight, DIGIT e TacTip. Ricava il vincolo di luminosità, spiega il problema dell’apertura e confronta Horn–Schunck con Lucas–Kanade. Chiudi con Time-to-Contact e CASR. |
| 05 | 16 nov | [Bianchi_Robotic Tactile Sensing_Integration_ITS_Tactip.pdf](./05_Bianchi_Robotic%20Tactile%20Sensing_Integration_ITS_Tactip.pdf) | Spiega come integrare la misura ottica con la ricostruzione intrinseca su una superficie deformabile. |
| 06 | 16 nov | [Temperature Sensors.pdf](./06_Temperature%20Sensors.pdf) | Confronta termocoppie, RTD e termistori per principio fisico, segnale e limiti. |
| 07 | 17 nov | [Tactile Sensors for Robotics and Advanced Human Machine_partIII_Thermosensation.pdf](./07_Tactile%20Sensors%20for%20Robotics%20and%20Advanced%20Human%20Machine_partIII_Thermosensation.pdf) | Ripassa l’integrazione termotattile nelle mani robotiche e il ruolo degli ionogel transitori. Il 23 novembre riprendi il laboratorio sui sensori ottici. |
| 08 | 24–30 nov | [Bianchi_Telerobotics_part_1.pdf](./08_Bianchi_Telerobotics_part_1.pdf) | Disegna l’anello di teleoperazione. Confronta le architetture, poi studia ritardi, matrici ibride, impedenza trasmessa, trasparenza e stabilità assoluta. |
| 09 | 1–14 dic | [Bianchi_Telerobotics_part_2.pdf](./09_Bianchi_Telerobotics_part_2.pdf) | Ripassa PO e PC, dissipazione, TDPA con ritardi ed energy tank. Chiudi con feedback cutaneo, pareti virtuali, rendering aptico e prova sperimentale del TDPC. |

## Guida alle pagine

Le date seguono il registro. Le pagine sono una guida ricavata dai titoli delle slide. Il docente non ha indicato singole pagine da escludere.

| Quando | Sezione e pagine originali | Obiettivo |
|---|---|---|
| 21–22 set | 01 e 02-01, pp. 1–63 della parte I | Tatto umano, recettori, esplorazione, trasduzione e caratteristiche dei sensori. |
| 28–29 set | 02-02, pp. 64–117 | Gauge factor, ponte di Wheatstone, cablaggi, compensazione, trazione, flessione e campionamento. |
| 6 ott | 02-03, pp. 118–166 | Amplificazione differenziale, Butterworth e conversione. |
| 12–13 ott | 02-04, pp. 167–212 → 03 → 02-04, pp. 213–225 | Maltese Cross, calibrazione, sensibilità, condizionamento e ricostruzione. Affianca [03a e 03b degli appunti utili](../Appunti_Utili/README.md) per compliance e minimi quadrati. |
| 13–20 ott | 03b, pp. 226–243, 244–280 e 281–333 | Contatti, centroide, unicità, ellissoide, metodi iterativi e superfici deformabili. |
| 26 ott | [Laboratori](../Appunti_Utili/README.md) | Dalle tensioni alla stima di forza, momento e posizione. |
| 27 ott | 04-01, pp. 1–32 | GelSight, DIGIT, TacTip e famiglie di metodi per il flusso ottico. |
| 2–3 nov | 04-01, pp. 33–64 e 65–79 | Vincolo di luminosità, apertura, Horn–Schunck globale e Lucas–Kanade locale e pesato. |
| 9–10 nov | 04-02 e 04-03, pp. 80–205 | Priorità a CASR (81–90), illusione del barbiere e controllo con DIGIT (da p. 106). Per i casi successivi verifica quali esempi hai discusso a lezione. Ripeti il [laboratorio](../Appunti_Utili/04a_Optical_Flow/). |
| 16–17 nov | 05 → 06 → 07 | ITS con TacTip, termocoppie, RTD, termistori e integrazione termotattile. |
| 23 nov | [Sensori tattili](../Appunti_Utili/07a_Sensori_Tattili/) | Elaborazione delle immagini da sensori ottici morbidi. |
| 24–30 nov | 08, pp. 1–27 e 28–112 | Architetture, stabilità e trasparenza. Alle pp. 99–112 affianca la nota 08a per realtà positiva e Llewellyn. |
| 1 dic | 09, pp. 1–52 | Ricava l’attivazione del controllore di passività. Spiega perché i ritardi e il feedback locale complicano il bilancio energetico. |
| 7 dic | 09, pp. 53–102 e 103–141 | Feedback cutaneo, chirurgia, virtual fixtures, pareti virtuali e rendering aptico. |
| 14 dic | Ripasso del file 09 | Descrivi l’esperimento TDPC e cosa misureresti per controllare la passività. |

## Controllo prima del ripasso

- [ ] So ricavare l’uscita del ponte e spiegare la compensazione termica.
- [ ] So passare dalla misura al centroide di contatto.
- [ ] So confrontare le ipotesi e le funzioni obiettivo dei due metodi di optical flow.
- [ ] So distinguere la misura della temperatura dalla discriminazione di un materiale.
- [ ] So discutere stabilità e trasparenza e ricavare quando interviene il controllore di passività.

---

[Materiali originali UniPi](https://unipiit.sharepoint.com/sites/a__td_71080/Shared%20Documents/Forms/AllItems.aspx?id=%2Fsites%2Fa__td_71080%2FShared%20Documents%2FGeneral) · [Registro delle lezioni](https://unimap.unipi.it/registri/dettregistriNEW.php?re=11128160::::&ri=012845)

La classificazione segue il registro e l’avviso di Matteo Bianchi del 14 dicembre 2026. Per la prova il docente indica le slide e le spiegazioni in aula come fonti sufficienti.
