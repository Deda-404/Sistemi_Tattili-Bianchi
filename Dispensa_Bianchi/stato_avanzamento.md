# Stato della revisione della PR 1

Ramo `codex/dispensa-bianchi`. Bozza di riferimento 00ff431. Conteggi del nuovo ciclo per pagina fisica. La colonna V riguarda il confronto inverso individuale dei contenuti didattici. Le pagine esclusivamente organizzative O sono controllate e registrate separatamente. Le letture in tavola precedenti sono conservate in copertura.csv. Il secondo passaggio globale resta da fare.

|Cap.|Fonti in ordine|Tot.|Lette|Integrate didattiche|V|O|Ripresa e controlli pendenti|
|---|---|---:|---:|---:|---:|---:|---|
|A|01, 02-01|77|77|68|65|9|§§ 1.1–1.7 redatti. 02-01 pp. 20, 27, 33 da chiarire, confronto delle bande pp. 34 e 62 documentato|
|B|02-02, 02-03|103|103|95|93|8|§§ 2.1–2.10 redatti. Restano da chiarire gli schemi 149 e 157 e da ricontrollare la corrispondenza con gli eventuali dati di laboratorio|
|C|02-04 loc. 1–46, 03, 02-04 loc. 47–59|84|84|81|80|3|§§ 3.1–3.6 redatti. 02-04 p. 214, notazione degli indici nel caso a tre griglie da chiarire|
|D|03b|108|54|50|50|4|§§ 4.1–4.3 redatti. 03b loc. 55, orig. 280. Ellissoide, iterazioni, dispositivi e laboratorio|
|E|04-01, 04-02, 04-03|205|0|0|0|0|04-01 loc. 1. Architetture, HS, LK, CASR e applicazioni|
|F|05, 06, 07|103|0|0|0|0|05 loc. 1. Mappe, polarità, grafici termici|
|G|08|112|0|0|0|0|08 loc. 1. Anelli, ibridi, realtà positiva, Llewellyn|
|H|09|141|0|0|0|0|09 loc. 1. Bilanci, ritardi, FYD, parete e laboratorio|

Per le sezioni, le formule e le figure ancora da rivedere si veda [la valutazione per capitolo](revisione_iniziale.md). Dal § 4.4 fino ad H i testi rimangono alla stesura 00ff431 finché non indicato diversamente. Ultimo salvataggio effettivo del registro con `git log -1 -- Dispensa_Bianchi/stato_avanzamento.md`.

Prima lettura analitica e confronto inverso locale di A, B e C eseguiti. Le sei pagine dubbie sono integrate e non conteggiate in V. Verificare anche la portata del programma 01 p. 12 alla lettura di 09. Resta la seconda revisione globale su tutti i file.

Ripresa da `Appunti_Fondamentali/03b_Force_Sensing_pp226-333.pdf`, locale 55, originale 280. Capitolo D, § 4.4. Completare il confronto con la bozza, poi integrare anche le note e i dati di laboratorio 03c–03f degli utili. Le note 03a e 03b degli utili sono già state lette individualmente e integrate nel capitolo C. Precedente commit utile f93da24. Ultima compilazione A–H, 162 pagine, Typst Python 0.15.2, prova da ZIP identica.
