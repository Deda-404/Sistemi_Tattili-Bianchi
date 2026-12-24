#import "../stile.typ": *
#pagebreak(weak: true)
= Dal gesto alla misura <cap-A>

== Premessa
#fonte("01_Tactile Systems for Robotics_Intro.pdf · orig. e loc. 1–14 · Calendario_Lezioni.pdf, pp. 1–3 · Suggerimenti_Prof.png, 14 dicembre")

Come afferrare un frutto senza schiacciarlo? Una telecamera aiuta a scegliere dove chiudere le dita. Una volta che il frutto nasconde la superficie interna della pinza, due prese dall'aspetto simile possono avere esiti opposti. In una la buccia sta cedendo, nell'altra il frutto comincia a scivolare. Per decidere se allentare o stringere la presa occorre capire come il contatto evolve sotto carico.

L'*aptica* (_haptics_, dal greco _haptesthai_, toccare) studia il tatto. La mano, organo privilegiato dell'esplorazione, è allo stesso tempo lo strumento che modifica lo stimolo e la sede di molte misure. Le neuroscienze studiano come dall'attività sensoriale si arrivi a una percezione. In robotica si sceglie quale funzione riprodurre, come acquisire informazione sul contatto (_sensing_) e come restituire uno stimolo a una persona (_rendering_). Per leggere la @fig-aptica conviene seguire separatamente i due percorsi.

#ill("aptica", 68%, [Dalla cute alla rappresentazione sensoriale e dal sensore all'interfaccia. Fonte 01, p. 10, con esempi di Fani et al. e Yuan et al.]) <fig-aptica>

In basso a destra, un dispositivo osserva una superficie e produce un'immagine. Per un robot autonomo può bastare che un algoritmo ne ricavi un allarme di scorrimento. A sinistra, il destinatario è una persona. Un'interfaccia aptica comprende sensori, attuatori e controllo. Misura il gesto, lo mette in relazione con un ambiente reale o simulato e produce uno stimolo percepibile. Un avviso vibratorio comunica un evento. Una forza che si oppone alla chiusura delle dita modifica anche il moto. In questo secondo caso si deve valutare l'energia che l'attuatore può scambiare con l'utente.

=== Dall'osservazione a una domanda sperimentale

I quattro casi di 01, p. 4, illustrano scelte diverse. Per un braccio che manipola oggetti su un tavolo (Averta et al., 2020) chiediamo quando sia sicuro sollevare. Per il polpastrello ottico (Lepora et al., 2021) chiediamo quali spostamenti interni siano informativi. Nel sistema indossato al braccio (Fani et al., 2018) interessa dove il corpo riceve lo stimolo. Nell'interazione con oggetti virtuali (Meli et al., 2014) il contatto deve essere calcolato a partire dal gesto. Sono domande motivate dalle immagini. I fotogrammi non forniscono una misura di prestazione.

Il confronto attribuito a Johansson (2005) in 01, p. 7, affianca le condizioni “normal” e “blocked”. Per isolare il contributo della sensibilità si potrebbe ripetere una manipolazione mantenendo uguali oggetti, obiettivo e visibilità. Si misurerebbero separatamente tempo, errori di presa e carico massimo. Un soggetto potrebbe compensare la perdita di un indizio rallentando e guardando le dita. Un eguale numero di successi nasconderebbe allora un cambiamento di strategia. Questo è un possibile disegno di prova. Dai due fotogrammi non si ricavano protocollo di blocco, tempi né differenze statistiche.

=== Percorso di studio e prova orale

La prova orale richiede di discutere criticamente percezione umana, sistemi aptici, sensori di forza e tattili, progetto, controllo e teleoperazione bilaterale. Le discussioni guidate, le dimostrazioni e i casi sperimentali servono ad applicare la teoria. Per preparare un caso conviene partire dal compito, disegnare la catena fisica, identificare la misura disponibile e indicare un risultato che smentirebbe il modello adottato.

Il programma di 01, p. 12, si può seguire in entrambe le direzioni. Dalla mano al robot si passa dai recettori alla trasduzione (@cap-B), al progetto multiasse (@cap-C) e alla localizzazione del contatto (@cap-D). Le immagini e le unità inerziali aggiungono indizi spaziali e temporali (@cap-E), la misura termica aiuta a distinguere materiali (@cap-F). Tornando all'utente, le interfacce a impedenza o ammettenza collegano moto e forza (@cap-G). Dispositivi indossabili, sostituzione cutanea e ambienti virtuali o aumentati richiedono di scegliere quali indizi restituire (@cap-H). Per il canale ritardato il programma menziona anche riferimento e perdite di energia, energie entranti e uscenti, TDPC unificato e variabili d'onda. L'elenco iniziale da solo non indica il dettaglio svolto in aula.

La p. 14 ammette la discussione di articoli e casi applicativi. Nell'avviso del 14 dicembre il docente indica come sufficienti le slide aggiornate e le spiegazioni in aula. La p. 13 suggerisce, come riferimento, B. Siciliano e O. Khatib (a cura di), _Springer Handbook of Robotics_, seconda edizione, capitoli sui sensori di forza e tattili, sull'aptica e sulla telerobotica. I materiali sono distribuiti sulla piattaforma universitaria. Questa dispensa ricostruisce le lezioni dalle fonti disponibili, senza registrazioni. Le domande proposte servono all'autovalutazione.

Il registro distingue 48 ore di lezione e 9 di esercitazione, il 26 ottobre, 10 novembre e 14 dicembre per 3, 2 e 4 ore. Il 23 novembre è una lezione pratica. Il 5 ottobre l'attività è sospesa e il 9 novembre si tiene solo la prima ora. I prefissi delle fonti seguono le guide del repository. La pagina originale conta la copertina, la locale riparte da uno in ogni segmento.

== Perché il tatto richiede un'azione
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. e loc. 1–19")

La robotica studia il tatto da tanto tempo quanto la visione. La loro diversa diffusione industriale, richiamata all'inizio del corso, pone una domanda di progetto. Quali informazioni si possono raccogliere con un'unica architettura? Prima di confrontare le tecnologie, leggiamo per righe la @fig-compiti. Ciascuna riga conserva lo scopo del gesto passando dalla mano umana al robot.

#ill("compiti", 96%, [Manipolazione, esplorazione e risposta a un contatto esterno. Fonte 02-01, pp. 4–5, Springer Handbook of Robotics, 2016.]) <fig-compiti>

*Manipolare.* Abbottonare una camicia richiede piccoli aggiustamenti mentre il tessuto nasconde parte del bottone. Nella pinza robotica interessa dove sono i contatti, come si muovono e se le forze mantengono la presa stabile. Aumentare la forza può arrestare uno scorrimento, ma può anche danneggiare il frutto della raccolta automatica. Per fragole e pomodori, esempi della p. 6, localizzare il frutto prima della presa e regolare il serraggio durante il distacco sono problemi distinti.

*Esplorare.* Facendo scorrere il dito su campioni diversi si cerca un'informazione sulla superficie. Premendo si interroga la risposta alla deformazione. Anche a riposo, il contatto termico può offrire un indizio sul materiale. L'identificazione dell'oggetto richiede di combinare questi indizi locali con la posizione in cui sono stati acquisiti.

*Reagire.* Se una persona tocca il braccio del robot, il contatto può avvenire lontano dalla pinza. Un sensore sul solo polpastrello non copre il tratto urtato. Per distinguere un tocco leggero da un impatto contano anche la banda e il ritardo. Nelle applicazioni remote, dalle aree pericolose all'esplorazione subacquea o spaziale, la reazione locale e l'informazione inviata all'operatore possono avere tempi diversi. Nella micromanipolazione e nella chirurgia assistita si aggiunge il problema di cambiare scala.

=== Che cosa si misura davvero

Una matrice CCD trasferisce sequenzialmente le cariche verso un'uscita comune nello schema di p. 8. La matrice CMOS illustrata integra elettronica nei pixel e consente letture in parallelo. In entrambi i casi si ottiene una griglia regolare di campioni senza toccare l'oggetto. L'integrazione di milioni di elementi, la lettura efficiente e la fabbricazione su larga scala spiegano l'utilità di un formato comune di immagine.

Sul dito bisogna già scegliere tra una forza normale in newton e una pressione in pascal. La prima somma i contributi locali. La seconda può evidenziare una concentrazione pericolosa anche a forza totale modesta. Lo stesso vale per il taglio tangenziale e la sua distribuzione. Vibrazione, deformazione, scorrimento, tessitura superficiale (_texture_), rugosità, temperatura e flusso termico richiedono interpretazioni diverse. Una telecamera interna può osservare la pelle di un sensore ottico, ma per inferire una forza occorre conoscere anche la risposta meccanica della pelle.

*Ricostruzione meccanica dalle pp. 9–10.* Consideriamo una zona piana $A$ con normale costante e pressione compressiva $p_(n) (x,y) >= 0$. Suddividiamola in celle di area $Delta A_i$ in m². Se la pressione è quasi uniforme nella cella, questa trasmette $p_(n,i) Delta A_i$ newton. Sommando le forze parallele e affinando la suddivisione si ricava
$ F_n approx sum_i p_(n,i) Delta A_i, quad F_n = integral.double_A p_(n) (x,y) dif A, quad overline(p)_n = F_n / A . $ <pressione>
Qui $A$ indica anche l'area totale positiva nell'ultimo rapporto. Su una superficie curva cambiano le direzioni. Si devono sommare le trazioni vettoriali in un riferimento comune prima di proiettarle.

*Esempio didattico.* Su un'impronta di 100 mm² una pinza esercita 2 N. Poiché 1 mm² vale $10^(-6)$ m², la pressione media è $2/10^(-4)=20 000$ Pa, cioè 20 kPa. Se su due metà di uguale area si hanno 30 e 10 kPa, la prima contribuisce con $30 000 dot 50 dot 10^(-6)=1,5$ N, la seconda con 0,5 N. Il totale torna a 2 N e il picco supera la media del 50%. Un solo canale di forza non distingue i due profili. Misurare anche il momento aiuterebbe a distinguere questi carichi asimmetrici, ma lascerebbe indeterminate molte distribuzioni simmetriche.

La pressione stessa dipende dal comando. La forza applicata, la direzione e la velocità di avvicinamento, la geometria, il moto e la cedevolezza del rivestimento determinano il segnale. In appoggio statico, durante lo scorrimento e all'impatto si eccitano dinamiche diverse. Il controllo cambia il contatto al campione successivo. Questa dipendenza rende il progetto meccanico parte dell'esperimento.

Una copertura cedevole si adatta a superfici curve e distribuisce il carico, ma può introdurre non linearità, isteresi e deriva. Un attrito elevato aiuta a trattenere e ostacola il riposizionamento per scorrimento. Irrigidire la protezione contro urti e abrasione può modificare il dettaglio trasmesso ai sensori. Estendere la copertura aggiunge cavi, punti di flessione e dati da trasferire. Il compromesso coinvolge così prestazioni, strategia di manipolazione e sicurezza dell'interazione.

=== Sette coordinate della luce e infiniti gradi di libertà del contatto

La @fig-raggi rappresenta più posizioni di osservazione dentro uno stesso volume. Per ciascuna posizione il ventaglio di raggi descrive le direzioni da cui arriva luce.

#ill("raggi", 61%, [Campionamento della luce per posizione e direzione. Fonte 02-01, p. 16, S. E. Palmer, Vision Science, 1999.]) <fig-raggi>

La funzione plenottica associa un valore del campo luminoso a una direzione $l$, alla posizione di osservazione $v$ in metri, alla lunghezza d'onda $lambda$ e all'istante $t$ in secondi. Conserviamo il dominio formale delle slide, usando lunghezze d'onda fisicamente positive.
$ p(l,v,lambda,t), quad l in S^2, quad v in RR^3, quad lambda in RR, quad t in RR^+ . $ <pleno>
Il versore $l$ appartiene alla sfera unitaria. Le sue tre componenti soddisfano $l_x^2+l_y^2+l_z^2=1$, quindi bastano localmente due angoli. Sommando due coordinate direzionali, tre di posizione, una spettrale e una temporale otteniamo sette variabili indipendenti. Il numero sette descrive il dominio della funzione. Memorizzarne tutti i valori richiederebbe comunque un continuo di campioni.

Una camera ideale a foro centrale fissa $v$. Le due coordinate del pixel individuano una direzione. L'esposizione raccoglie luce per un intervallo temporale e il canale cromatico risponde a una banda di lunghezze d'onda. La descrizione percettiva in tinta, saturazione e luminosità riduce ulteriormente la complessità. Dalla terna non si ricostruisce in generale l'intero spettro. L'esempio di p. 17 mostra che una rappresentazione utile può perdere informazione.

Per il tatto si considerino invece i due corpi della @fig-profili. Il grigio conserva la forma iniziale e il contorno scuro mostra la configurazione dopo il carico. Entrambi i corpi cambiano forma.

#ill("profili", 57%, [Dal primo contatto alla deformazione dei solidi A e B. Fonte 02-01, p. 18, V. Hayward, “Is there a ‘plenhaptic’ function?”, 2011.]) <fig-profili>

Per specificare come è stato prodotto lo stimolo si può dover assegnare lo spostamento di ogni punto dei corpi. In un modello continuo la configurazione stessa è una funzione. Una discretizzazione con $N$ nodi e tre spostamenti per nodo ha $3N$ incognite prima dei vincoli. Aumentando la risoluzione può aumentare $N$ senza un limite fissato dal problema generale. È qui che si colloca la difficoltà delle pp. 12–19. Anche se lo spazio fisico è tridimensionale, lo spazio delle configurazioni deformate ha in generale dimensione infinita.

La relazione @pressione propone una riduzione drastica di questo problema. Si sceglie di conservare un integrale del campo. Se interessa la stabilità di una presa, si potranno aggiungere i momenti e un modello di attrito. Se interessa dove inizia a scorrere la pelle, si vorrà invece osservare il campo locale. La domanda biologica diventa allora precisa. Quali proprietà del contatto seleziona la mano e quali movimenti le rendono accessibili?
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
