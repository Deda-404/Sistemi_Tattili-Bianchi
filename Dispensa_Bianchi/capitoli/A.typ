#import "../stile.typ": *
#pagebreak(weak: true)
= Dal gesto alla misura <cap-A>

== Premessa
#fonte("01_Tactile Systems for Robotics_Intro.pdf · orig. 1-14 / loc. 1-14")

Come afferrare un frutto senza schiacciarlo? Una telecamera aiuta a scegliere dove chiudere le dita. Durante la presa servono anche indizi sulla pressione e sull’inizio dello scorrimento. Il problema ha due versi. Interroghiamo l’oggetto per decidere come muoverci e, in teleoperazione, restituiamo all’operatore qualcosa di quell’interazione. L’aptica (_haptics_) comprende lo studio del tatto, la sua acquisizione artificiale e la restituzione di stimoli (_rendering_).

Le pp. 3–10 del file 01 affiancano il problema biologico e quello ingegneristico. Studiando la mano si cercano i meccanismi che rendono possibile la percezione. Nel robot si deve scegliere quali funzioni riprodurre. Il sensore converte l’interazione in informazioni per il controllo. L’interfaccia aptica usa sensori, attuatori e controllo per trasferire informazione, ed eventualmente energia, all’utilizzatore.

Questa è una ricostruzione documentata. Mancano registrazioni verificabili delle lezioni. La p. 14 prevede un orale con possibile discussione di articoli e casi. L’avviso del 14 dicembre (`Suggerimenti_Prof.png`) considera sufficienti slide e spiegazioni in aula. Le letture integrali sono quindi facoltative. Gli esercizi di queste pagine sono proposte di studio.

Il registro (`Calendario_Lezioni.pdf`, pp. 1–3) distingue 48 ore di lezione e 9 di esercitazione, il 26 ottobre, 10 novembre e 14 dicembre per 3, 2 e 4 ore. Il 23 novembre è una lezione pratica. Il 5 ottobre l’attività è sospesa e il 9 novembre si tiene solo la prima ora. L’ordine per blocchi segue il registro. Le suddivisioni per pagina sono orientative, come nei quattro README. Nelle fonti si conta la copertina, distinguendo la pagina del documento originale dalla posizione nel PDF suddiviso. I prefissi nelle didascalie rinviano ai file indicati nella sezione.
== Perché il tatto richiede un’azione
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. 1-19 / loc. 1-19")

Con un sensore CCD o CMOS si raccoglie in parallelo un’immagine a distanza. Anche qui si riduce l’informazione. La funzione plenottica descrive la luce per direzione unitaria $l$, posizione $v$, lunghezza d’onda $lambda$ e tempo $t$.
$ p(l,v,lambda,t), quad l in S^2, quad v in RR^3, quad lambda in RR, quad t in RR^+ $ <pleno>
Due coordinate angolari, tre spaziali, una spettrale e una temporale danno sette variabili. La rappresentazione del colore in tinta, saturazione e luminosità comprime lo spettro. Al contatto, già il passaggio dalla configurazione iniziale a quella deformata coinvolge campi distribuiti. Senza semplificare la meccanica non si ottiene un analogo elenco finito e universale.

Un sensore sul polpastrello può dover separare pressione, taglio, vibrazioni, attrito, tessitura superficiale (_texture_), temperatura e flusso termico. Cambiando velocità di esplorazione o rivestimento cambia il segnale a oggetto invariato. Un rivestimento cedevole favorisce l’adattamento alla forma e redistribuisce gli sforzi. L’attrito che stabilizza la presa può ostacolare uno scorrimento voluto. Urti, abrasione, cablaggio e copertura di superfici curve impongono ulteriori compromessi. Conviene partire dal compito, per esempio reagire all’urto, riconoscere una superficie o regolare la forza di presa.
== Pelle, movimento e percezione estesa
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. 20-36 / loc. 20-36")

La cinestesia (_kinaesthesia_) dà informazione su configurazione e movimento del corpo. Vi contribuiscono recettori articolari, fusi neuromuscolari sensibili alla lunghezza e alla sua variazione, tensione passiva e segnali della pelle. La sensibilità cutanea (_cutaneous sensing_) dipende dalla stimolazione della cute. L’integrazione permette di riferire un’impressione locale alla postura e allo sforzo.

Nella figura seguente si leggono per colonne i gesti e le proprietà che rendono osservabili.
#ill("gesti", 46%, [Procedure esplorative · 02-01, p. 21 · Lederman e Klatzky, 1993]) <fig-gesti>
Il moto laterale rivela la tessitura, la pressione la durezza, il contatto statico la temperatura. Il sollevamento senza sostegno informa sul peso. Avvolgere con la mano stima forma globale e volume, seguire il contorno precisa la forma. L’interfaccia di p. 22 aumenta lo stiramento cutaneo durante il moto attivo del dito. Cambiando questo indizio si modifica la percezione della configurazione della mano. Le pp. 24–28 collegano due idee. Il corpo trasforma fisicamente lo stimolo (_morphological computation_) e il soggetto sceglie attivamente come esplorare (_active sensing_).

La pelle rappresenta circa il 15% della massa corporea nelle slide. La cute glabra comprende la superficie palmare delle dita. Nella cute pelosa sono ricordate anche le afferenze CT legate alle carezze. Nella tabella, ricavata da p. 34, il campo è espresso in mm e la banda indicativa in Hz. Il segno + conserva la notazione della fonte.
#table(columns:(1.2fr,1fr,1fr,1fr,2fr),[Recettore],[Adatt.],[Campo],[Banda],[Indizio],
[Merkel],[lento],[≈0,5],[0–100+],[Pressione sostenuta],
[Meissner],[rapido],[3–4],[10–300+],[Inizio dello slittamento],
[Ruffini],[lento],[10+],[0–300+],[Stiramento del tessuto],
[Pacini],[rapido],[20+],[20–900+],[Vibrazioni rapide])
Merkel e Meissner sono superficiali, Ruffini e Pacini più profondi. Le densità massime indicate nello stesso ordine sono 500+, 100+, 10+ e 20+ per centimetro quadrato. Una risposta sostenuta conserva informazione durante una pressione costante. Una risposta rapida evidenzia soprattutto i cambiamenti. Per caldo e freddo lo schema a p. 35 distingue vie sensoriali dalla cute attraverso il midollo.
#nota("Dato da verificare")[Le pp. 20 e 27 indicano circa 12 000 afferenze nella mano. La p. 33 indica circa 2 000 per polpastrello e 10 000 nel resto della cute glabra. Per cinque dita si otterrebbero 20 000. Non è chiarito se i conteggi riguardino popolazioni confrontabili.]

La percezione estesa (_extended tactile perception_) lega corpo, ambiente e azione. La meccanica del dito morbido trasforma gli stimoli prima dell’elaborazione. In una mano robotica la scelta del materiale diventa così parte del metodo di misura.
== Trasduzione e intervallo utile
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. 37-44 / loc. 37-44")

La trasduzione (_transduction_) può comportare più conversioni di energia. Per caratterizzare il sensore si considera la relazione ingresso–uscita. Con ingresso $x$ e uscita $y$, la legge ideale può essere una curva, una tabella o una retta $y=G x+O$. La sensibilità (_sensitivity_) è la pendenza, l’offset $O$ è l’uscita a ingresso nullo.

Lo _span_ è l’ampiezza dell’intervallo di ingresso utilizzabile entro l’incertezza specificata. Il fondo scala d’uscita (_full-scale output_, FSO) è la differenza delle uscite agli estremi. Il sovraccarico ammissibile è il limite oltre cui la prestazione può degradarsi. Il tempo di recupero misura il rientro in tolleranza.
$ G=(Delta y)/(Delta x), quad "DR"=F_max/F_min, quad "DR"_"dB"=20 log_10 ("DR") $ <dinamica>
Per una misura lineare da 0 a 1000 N e da 0 a 10 V si ottiene $G=0,01$ V/N. La minima forza distinguibile dal rumore è 0,1 N. La gamma dinamica (_dynamic range_) vale quindi 10 000, ossia 80 dB. Usare zero al denominatore confonderebbe l’origine della scala con la soglia.

#nota("Derivazione ricostruita")[Dal circuito equivalente a p. 44, la sorgente di tensione $V_s$ con impedenza serie $Z_s$ alimenta $Z_i$. La corrente è $V_s/(Z_s+Z_i)$, perciò $V_i=V_s Z_i/(Z_s+Z_i)$. Occorre $abs(Z_i) >> abs(Z_s)$ nella banda utile. Per la sorgente di corrente in parallelo il partitore dà $I_i=I_s Z_s/(Z_s+Z_i)$ e conviene l’ordine inverso.]
== Come leggere una calibrazione
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. 45-56 / loc. 45-56")

L’esempio di condizioni normali a p. 46 specifica 25 ± 10 °C, umidità relativa al più 90% e pressione 88–100 kPa, con ingresso lento e senza sollecitazioni esterne. Si applicano ingressi noti in salita e discesa, registrando le uscite. La retta ideale ha pendenza unitaria solo dopo normalizzazione opportuna. A p. 47 la retta da 0 a 1000 psi e da 0 a 5 V ha pendenza 5 mV/psi, ma in percentuale dei rispettivi fondi scala si legge 100 su 100. A grandezze confrontabili l’errore della p. 48 è $e=Y-X$, valore indicato meno valore vero. L’accuratezza descrive la vicinanza al riferimento. Una banda di incertezza in percentuale del FSO esprime lo scostamento ammesso. Separare guadagno, offset e non linearità suggerisce che cosa correggere.

Si confrontino le distanze verticali a ingresso fissato nei due diagrammi.
#ill("cicli", 47%, [Ascissa in percentuale del campo, ordinata in percentuale del FSO · 02-01, p. 50]) <fig-cicli>
In alto si cambia verso, cercando la massima differenza tra andata e ritorno, ossia l’isteresi (_hysteresis_). In basso si confrontano cicli nello stesso verso e nelle stesse condizioni per valutare la ripetibilità (_repeatability_). I grafici illustrano definizioni, non una serie di prove numeriche.

Per la linearità si deve precisare la retta di confronto, passante per gli estremi, intermedia tra rette limite oppure ai minimi quadrati. La misura sul ciclo include l’isteresi. La conformità usa invece la curva teorica anche non lineare. La risoluzione è il passo fra uscite distinguibili, la soglia è il passo d’ingresso che provoca un cambiamento.

La risposta in frequenza specifica rapporto di ampiezze e sfasamento. Nel tempo si distinguono riscaldamento iniziale, tempo per raggiungere ad esempio il 95% o 98%, salita tra due soglie (10–90% o 5–90%) e costante di tempo al 63% nella convenzione riportata. Il ritardo nel controllo può favorire oscillazioni. Temperatura, umidità, pressione, vibrazioni e urti modificano le prestazioni durante e dopo l’esposizione. Per l’affidabilità si specificano durata o numero di cicli e probabilità di svolgere il compito nelle condizioni date.
*Derivazione ricostruita.* Prendiamo come riferimento $y_0(x)=G x+O$. Se il sensore ha errore di zero $delta O$ ed errore di guadagno $delta G$, la differenza $y-y_0=delta O+x delta G$ è costante soltanto quando il guadagno è corretto. A ingresso nullo si isola l’offset. Un secondo punto distinto consente di ricavare la pendenza, ma con due soli punti non si può controllare se la legge fra gli estremi sia lineare.

Per confrontare cicli diversi conviene rapportare lo scarto massimo al medesimo fondo scala. Se $y_u,y_d$ sono le uscite in salita e discesa allo stesso ingresso, dalla definizione grafica si ottiene
$ H_"%"=100 (max_x abs(y_u(x)-y_d(x)))/"FSO". $ <ist>
L’indice richiede ingressi confrontabili e FSO diverso da zero. Per la ripetibilità si cambia la coppia di curve, mantenendo lo stesso verso. Applicheremo questa distinzione alle masse del laboratorio di ottobre.
#pagebreak()
== Due classificazioni indipendenti
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. 57-63 / loc. 57-63")

La percezione per l’azione (_perception for action_) guida la presa e rileva lo slittamento. L’azione per la percezione (_action for perception_) sceglie il gesto per riconoscere l’oggetto. Un secondo asse riguarda la posizione del sensore. Una misura intrinseca risale al contatto da angoli articolari o forze e momenti interni. Una estrinseca campiona direttamente sulla superficie, per esempio una distribuzione di pressioni. Per iniziare dalla misura interna occorre convertire in tensione la piccola deformazione di un elemento elastico.
La p. 58 mostra il controllo di un contatto leggero su quattro oggetti, tre con dimensioni 20, 30 e 40 mm e uno morbido irregolare. Si usa un riferimento $r=0.7$ per la deformazione valutata mediante similarità strutturale rispetto all’assenza di contatto (SSIM, @ssim). È un riferimento sul segnale d’immagine. Non specifica una forza in newton.

*Come scegliere la misura.* Partiamo dalle procedure di p. 21 e dalle due classificazioni delle pp. 57–63. La stessa azione può cambiare obiettivo durante una presa. Le combinazioni in tabella sono esempi ragionati.

#table(columns:(1.1fr,1.4fr,1.4fr),[Compito],[Indizio intrinseco],[Indizio estrinseco],
[Trattenere il frutto],[Risultante al polso per controllare il carico globale.],[Moto locale della pelle per riconoscere l’inizio di uno scorrimento.],
[Esplorare il frutto],[Forza durante un affondamento imposto per confrontare due risposte.],[Estensione dell’area di contatto al crescere della forza.])
Il peso complessivo può rimanere invariato mentre le dita stringono di più. Infatti, due forze uguali, opposte e collineari danno risultante nulla e momento totale nullo rispetto a qualunque polo. Per la regolazione della presa interessa anche ciò che si annulla nella somma. Ritroveremo questo esempio nelle forze interne del @cap-D.

#nota("Controllo dimensionale")[Dall’esempio di p. 43, 0,1 N producono 1 mV. Questa è la tensione da distinguere per non perdere la soglia del sensore. Con una banda di rumore maggiore il limite effettivo della catena può peggiorare anche se la pendenza statica resta la stessa.]
#ripasso

*Perché la stessa mano può servire due compiti?* In presa la misura chiude la regolazione. In esplorazione il moto è un ingresso scelto per generare una misura informativa.

*Che cosa cambia dimezzando la soglia di p. 43?* A fondo scala e guadagno invariati il rapporto raddoppia. Il guadagno in decibel è $20 log_10 2$, circa 6 dB, mentre lo span rimane 1000 N.

*Come separare isteresi e ripetibilità?* Si torna allo stesso ingresso. Prima si confrontano salite successive, poi una salita e una discesa. Una curva che si ripete identica a ogni ciclo può avere un ampio scarto fra i due versi.
