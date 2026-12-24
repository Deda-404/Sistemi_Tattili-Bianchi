#import "../stile.typ": *
#pagebreak(weak: true)
= Forma e temperatura al contatto <cap-F>

== Usare l’immagine per correggere la geometria
#fonte("05_Bianchi_Robotic Tactile Sensing_Integration_ITS_Tactip.pdf · orig. 1-12 / loc. 1-12")

Un dito morbido resta premuto a profondità costante. Se il materiale rilassa, la forza può cambiare anche senza ulteriore affondamento. Una legge puramente elastica $f=h(Delta d)$ rischia di interpretare questa variazione come moto. Rilassamento, scorrimento viscoso, velocità e storia del carico motivano una seconda misura.

Il montaggio unisce TacTip e sensore forza/momento tramite un supporto in ABS stampato in 3D. Si misura otticamente lo spostamento normale e si usa la geometria aggiornata in @morbida e @its. A p. 7 di 05 tutti e tre i denominatori impiegano lo stesso $Delta d$. Questo equivale a imporre $Delta d_x=Delta d_y=Delta d_z=Delta d$ nel modello a tre componenti. Si sottrae la stessa lunghezza dai tre semiassi, non la stessa percentuale. Non occorre identificare la legge elastica completa. Rimane necessaria la calibrazione fra immagine e spostamento.

Le coordinate $z_m=(u_m,v_m)$ sono ora posizioni in pixel dei centri di $M$ marcatori. In ciascun punto $z$ del piano si sommano contributi gaussiani di larghezza $h$ (_Gaussian Kernel Density_, GKD).
$ hat(D)(z;h)=1/M sum_(m=1)^M 1/(2pi h^2) exp(-norm(z-z_m)^2/(2h^2)). $ <gkd>
Una larghezza vicina alla distanza media fra perni attenua la granularità. Una larghezza eccessiva fonde strutture vicine. La p. 12 considera la maggiore regione connessa sotto soglia nella densità, il minimo come centro e la distanza euclidea fra due centri consecutivi come spostamento del contatto.
== Dai cerchi alla deformazione del polpastrello
#fonte("05_Bianchi_Robotic Tactile Sensing_Integration_ITS_Tactip.pdf · orig. 13-29 / loc. 13-29")

Come si trovano i $z_m$ iniziali? Dopo conversione in grigio e filtraggio si identificano $N$ pixel di bordo $(u_i,v_i)$. La trasformata di Hough per cerchi associa a ciascuno tutti i centri e raggi compatibili.
$ (u_i-a)^2+(v_i-b)^2=r^2, quad a=u_i-r cos theta, quad b=v_i-r sin theta . $ <hough>
Al variare del raggio si ha una superficie conica nello spazio $(a,b,r)$. A raggio fissato i possibili centri descrivono una circonferenza. Si incrementa di uno l’accumulatore per ogni candidato. Per esempio $(105,80)$ vota per $(100,80,5)$ perché $5^2+0^2=25$. Più punti sullo stesso bordo si rinforzano. Si scelgono massimi locali sufficientemente sostenuti, quindi LK segue i centri nei fotogrammi successivi.

Lo schema collega l’elenco dei centri a tre uscite. La mappa cromatica rappresenta densità di marcatori. Non ha la scala di una pressione.
#ill("densita", 94%, [Dalla densità al punto, alla regione e all’indice di deformazione · 05, p. 27 · Marcello et al., 2025]) <fig-densita>
Rispetto alla mappa a riposo $hat(D)_0$ si introduce una differenza $Delta hat(D)$. Una volta fissato il verso positivo, il punto di contatto è il massimo della variazione, la regione $R$ è quella sopra soglia e il “volume” è l’integrale sulla regione.
$ V=integral.double_R Delta hat(D)(u,v) dif u dif v, quad Delta d=h(V). $ <voxel>
La lettera $h$ qui indica la curva di calibrazione. Un integrale di densità normalizzata non è automaticamente un volume in mm³. Inoltre il punto ottico di massima variazione e il centroide meccanico rispondono a definizioni diverse.
== Quanto migliora la localizzazione?
#fonte("05_Bianchi_Robotic Tactile Sensing_Integration_ITS_Tactip.pdf · orig. 30-35 / loc. 30-35")

Per la calibrazione centrale si riportano 12 affondamenti fino a 4 mm, immagini a 30 Hz e profondità a 20 Hz. L’adattamento di potenza risulta $Delta d=0,86894 V^(0,6179)$ in mm, con $R^2=0,9967$. I due segnali hanno cadenze diverse. Serve un riferimento temporale comune prima del confronto.

Nelle prove il robot preme verticalmente, mantiene il contatto 10 s e stima il centroide a 50 Hz. La p. 30 scrive “Three different contact locations” ma elenca A, B, C, D, E. Le figure successive mostrano cinque gruppi per tre profondità. La geometria riporta 28, 36 e 5,67 mm come L, W, H e semiassi 15,11, 18,49 e 4,74 mm. Nei grafici l’ordinata è la norma dell’errore in mm. Le medie indicate sono inferiori a 2 mm e per 4 mm di affondamento scendono sotto 1 mm. Non è un limite su ogni campione.
== La termocoppia misura una differenza
#fonte("06_Temperature Sensors.pdf · orig. 1-20 / loc. 1-20")

La deformazione informa sulla meccanica, ma non identifica lo scambio termico. In una termocoppia (_thermocouple_) l’effetto Seebeck produce una tensione fra estremi a temperature diverse. Se $sigma(T)$ è il coefficiente del materiale in V per grado, la p. 3 scrive $V_12=integral_(T_1)^(T_2) sigma(T) dif T$. Due materiali formano un giunto di misura a $T_C$ e terminano a $T_F$. Percorrendo i due tratti in verso opposto,
$ E(T_C,T_F)=integral_(T_F)^(T_C)(sigma_2-sigma_1) dif T=E(T_C,0)-E(T_F,0). $ <seebeck>
Si leggano i versi delle due leghe e il passaggio al rame. I terminali di riferimento sono alla stessa temperatura.
#ill("termocoppia", 70%, [Giunto di misura, riferimento e acquisizione · 06, p. 11]) <fig-termocoppia>
Le tabelle sono riferite a 0 °C. Un bagno di acqua e ghiaccio realizza direttamente questo riferimento. Altrimenti si misura $T_F$, si ricava dalla tabella $E(T_F,0)$, lo si somma alla tensione acquisita e si inverte la caratteristica. Sommare direttamente temperature dopo una conversione lineare è giustificato solo se la caratteristica è lineare nell’intervallo.

Per il tipo J, $T_F=30$ °C dà 1,536 mV. Aggiungendo 17,994 mV si ottengono 19,530 mV, corrispondenti a 358 °C. Cavi e morsetti di compensazione richiedono proprietà termoelettriche compatibili.
== Scelta del giunto e dei materiali
#fonte("06_Temperature Sensors.pdf · orig. 21-30 / loc. 21-30")

L’intervallo complessivo riportato è circa −200…2750 °C, tensione −10…50 mV, sensibilità 10–50 µV/°C e accuratezza indicativa 0,1–4 °C. Sono valori di panoramica. La guaina isolata rallenta lo scambio, il giunto a massa lo migliora, il giunto esposto è rapido ma inadatto agli ambienti corrosivi o pressurizzati.
#table(columns:(.5fr,1.5fr,1fr,1fr),[Tipo],[Coppia in tabella],[Normale, °C],[Esteso, °C],
[J],[Ferro/costantana],[−100…750],[−200…1100],
[K],[Chromel/alumel],[0…1100],[−100…1370],
[E],[Chromel/costantana],[−150…500],[−200…1000],
[T],[Rame/costantana],[−200…300],[−230…400],
[B],[Pt80Rh20/Pt94Rh6],[600…1650],[100…820],
[S],[Pt90Rh10/Pt],[550…1500],[0…1700],
[R],[Pt90Rh13/Pt],[550…1500],[0…1700],
[N],[Nicrosil/nichel],[0…1300],[—])
Si conservano le diciture di p. 25. Per B l’intervallo “esteso” indicato non comprende quello normale. Il limite superiore va verificato. Le pp. 27–30 sottolineano la sensibilità di J, la resistenza all’ossidazione di K e l’impiego di T a basse temperature. Il grafico di tensione in mV rispetto ai °C mostra pendenze diverse e curvature che rendono la tabella specifica della coppia.
== Termoresistenze e autoriscaldamento
#fonte("06_Temperature Sensors.pdf · orig. 31-42 / loc. 31-42")

Una termoresistenza (_Resistance Temperature Detector_, RTD) sfrutta la dipendenza della resistività metallica dalla temperatura. Per filo di lunghezza $L$, area $A$ e riferimento $R_0=R(0)$,
$ R(T)=rho(T)L/A approx R_0(1+alpha_1 T+alpha_2 T^2+alpha_3 T^3). $ <rtd>
Per la Pt100, 100 Ω a 0 °C e pendenza circa 0,392 Ω/°C, arrotondata a 0,4. Le pp. 33–35 indicano campi normali −180…800 °C (DIN) e −180…650 °C (JIS), −45…315 °C per Ni, −20…250 °C per Cu. Sono riportati accuratezze da ±0,0006 a 0,1 °C e deriva 0,0025 °C/anno, sotto 0,1 °C/anno per componenti industriali. Il platino costa di più. Sono menzionati anche tungsteno, rame, nichel e leghe. Guaina e supporto isolante proteggono il filo ma urti e vibrazioni restano critici.

Le pp. 37–38 riprendono @ponte. A p. 37 il disegno ha positivo a destra e la scritta è $V_S R_3/(R_2+R_3)-R_4/(R_1+R_4)$. Letta alla lettera sottrae un numero puro a una tensione. Entrambi i partitori vanno moltiplicati per $V_S$. A p. 39 il positivo passa a sinistra, sul ramo inferiore variabile. Poniamo $R_S=R(T_0)$ a destra, due bracci superiori $R$ e alimentazione $V_"AL"$. Sottraendo i partitori,
$ E(T)=V_"AL" (R(T)/(R+R(T))-R_S/(R+R_S))=V_"AL" (R Delta R)/((R+R(T))(R+R_S)). $ <pontertd>
Con $Delta R=R(T)-R_S$, a equilibrio si legge zero. La formula delle slide $V_"AL" Delta R/(R+R_S)$ richiede $R/(R+R(T)) approx 1$. È un’ulteriore approssimazione rispetto alla sola linearizzazione attorno a $T_0$.

Per 0–500 °C, $Delta R(500) approx 200$ Ω, $V_"AL"=24$ V e $R=24$ kΩ la corrente è circa 1 mA. La sensibilità media $[E(T)-E(T_0)]/(T-T_0)$ è circa $4 dot 10^(-4)$ V/°C. La potenza Joule $P=R(T) I^2$ riscalda il sensore. Con dissipazione $D=80$–100 mW/°C si ha $Delta T approx P/D$. Dimezzare la corrente riduce il riscaldamento a un quarto a parità di $R(T),D$.
== Termistori e intervallo di lavoro
#fonte("06_Temperature Sensors.pdf · orig. 43-47 / loc. 43-47")

Un termistore (_thermistor_) a semiconduttore o ossido metallico ha caratteristica fortemente non lineare. La resistenza diminuisce nel tipo a coefficiente negativo (NTC) e aumenta nel positivo (PTC). A p. 44 sono indicati circa 3–5% e il rapporto $(Delta R/R)/(Delta T/T)$. Non si deve confondere quel rapporto relativo con una pendenza in Ω/°C. La risoluzione indicativa è 0,01 °C, l’accuratezza circa 0,1 °C sul tratto 0–100 °C e il campo circa −50…250 °C.

La relazione di Steinhart–Hart usa $T$ in kelvin e costanti di calibrazione per la scala resistiva prescelta.
$ 1/T=A+B ln R+C(ln R)^3 . $ <steinhart>
Le curve in scala logaritmica di p. 46 rendono visibile la grande variazione delle NTC. Il termistore è rapido e sensibile, ma l’autoriscaldamento e la stabilità limitano il confronto con una RTD. La termocoppia si autoalimenta e richiede il riferimento termico.
== Portare la misura su una mano morbida
#fonte("07_Tactile Sensors for Robotics and Advanced Human Machine_partIII_Thermosensation.pdf · orig. 1-11 / loc. 1-11")

Le terminazioni periferiche con corpi cellulari nei gangli trigeminali e delle radici dorsali trasducono stimoli in impulsi. Le fibre Aβ, Aδ e C si distinguono per mielinizzazione e velocità. Sottopopolazioni C e Aδ codificano intervalli termici diversi. La p. 2 indica per i mammiferi circa −10…60 °C tra estremi. Nel robot il transitorio di contatto aggiunge un indizio sul materiale rispetto alla sola visione termica, soggetta anche a riflessioni e sovrapposizioni di temperatura.

I nanofili offrono sensibilità con fabbricazione complessa. Le pelli termorecettive integrano più canali. I reticoli di Bragg in fibra (FBG) richiedono interrogazione ottica, i materiali termocromici una lettura del colore. Gli idrogel conduttivi rispondono anche alla deformazione e risentono dell’evaporazione. Per conservare l’adattabilità della mano si cerca un materiale deformabile con lettura elettrica diretta.

Negli ionogel il liquido ionico è trattenuto in una rete polimerica. In corrente continua (DC) la migrazione può produrre accumulo e polarizzazione agli elettrodi. L’eccitazione alternata (AC) inverte periodicamente il moto, riducendo questi effetti. L’elemento richiede elettrodi, incapsulamento e condizionamento.
#nota("Approfondimento facoltativo")[`07a_transient_ionogels.pdf`, p. 1. Migliorini, Marcello e coautori precisano la preparazione per colata da soluzione acquosa con lattato di colina, alcol polivinilico e polivinilpirrolidone. È il dettaglio di composizione del caso sperimentale.]
== Separare temperatura e identificazione del materiale
#fonte("07_Tactile Sensors for Robotics and Advanced Human Machine_partIII_Thermosensation.pdf · orig. 12-21 / loc. 12-21")

La prova meccanica riporta allungamento $(55 plus.minus 10)$% e modulo $(3,3 plus.minus 1,1) dot 10^5$ Pa. Il confronto elettrico di p. 13 mostra la corrente in µA nel tempo per gradini di tensione di 0,1 V e 1 V. Con eccitazione alternata a 1 kHz i livelli sono più stabili. In continua al salto segue un transitorio che rende la lettura dipendente dall’istante scelto. La resistenza relativa di p. 14 cala con la temperatura e la pendenza si riduce alle temperature elevate.

Fra −22 e 56 °C si riportano risposta reversibile, risoluzione teorica circa 0,1 °C, isteresi inferiore a 2 °C e sensibilità incrociata alla forza sotto circa 0,05 °C/N. L’inizio della risposta è immediato, l’assestamento richiede 30–40 s. Il confronto seguente separa la dinamica iniziale dal valore finale.
#ill("calore", 72%, [Transitori a contatto con alluminio, vetro e legno · 07, p. 16]) <fig-calore>
Si confrontano il segnale di uscita in V e la sua derivata rispetto al tempo in secondi. Dopo il tratto iniziale a temperatura ambiente il contatto è indicato a 7 °C. La curva grigia dell’alluminio ha la salita più rapida, il vetro in blu segue e il legno in arancione è più lento. Il segno della variazione riguarda la tensione del circuito di lettura. Non si può identificarlo direttamente con quello della variazione di resistenza.

*Come leggere le due finestre temporali.* A sinistra si osserva la tendenza a regime. A destra il massimo della derivata del segnale distingue soprattutto i primi secondi. Per ottenere una pendenza dai campioni di tensione si divide la loro differenza per il tempo trascorso. Sostituire il solo numero di campioni al tempo falserebbe il confronto fra frequenze di acquisizione diverse. Le curve si riferiscono alla configurazione della prova e non isolano gli effetti di massa, forma o temperatura di partenza.

Sulla SoftHand la p. 18 riporta errore medio $0,69 plus.minus 0,602$ °C e RMSE 0,90 °C. La p. 19 distingue alluminio, legno, plastica e vetro con 88,33% di successo, 72,5% dopo 5 s e tempo medio di inferenza $3,76 plus.minus 2,75$ ms. Quest’ultimo non misura il tempo di acquisizione. La deriva equivalente di circa 3 °C in più giorni motiva ricalibrazione. Miniaturizzazione, film termoconduttivi, riscaldamento attivo iniziale e prove con masse e forme diverse sono prospettive indicate.
#pagebreak()
== Laboratorio del 23 novembre
#fonte("05_Bianchi_Robotic Tactile Sensing_Integration_ITS_Tactip.pdf · orig. 9-29 / loc. 9-29 · Appunti_Utili/07a_Sensori_Tattili · README.md e nodi ROS 2")

Nel pacchetto `07a_Sensori_Tattili` si confrontano `ros2_ws_esercitazione` e `ros2_ws_soluzione`. Le parti da completare riguardano elaborazione, densità e divergenza. I parametri seguenti sono quelli dichiarati nei nodi, modificabili al lancio.

+ `video_manager.py` alimenta la catena. In `image_processing.py` ridimensiona a larghezza 640, applica maschera circolare e filtraggio mediano di taglia 5. Il percorso `deep` comprende conversione LAB e soglia di Otsu. Cerca cerchi di raggio 1–5 px distanti almeno 12 px e inseguili con LK piramidale.
+ In `gaussian_kernel.py` deposita i centri su griglia, filtra con $h=15$, trasponi per indicizzare $[u,v]$ e applica il fattore di scala $M dot 15^2$ con 15 pixel/mm. Memorizza la densità a riposo. Usa soglia 0,1 e massimo della differenza. Per risoluzione unitaria somma nella maschera e dividi per $15^2$. Il modello predefinito è $-0,2112 V+4,1014 V^2$, distinto dal fit di p. 31.
+ In `divergence.py` confronta LK sui punti, HS a scala 0,5 e tracciamento dei marcatori. Per il campo sparso il fit affine stima le pendenze di $u,v$ in un raggio di 60 px con almeno cinque vicini. La traccia del gradiente dà la divergenza. Un salto mediano oltre 8 px segnala una possibile nuova rilevazione. Nel ramo denso le differenze interne usano i vicini a distanza uno.
+ Osserva le mappe di densità e variazione, il punto in camera e nel corpo e la deformazione. Se manca una regione sopra soglia il codice azzera la deformazione. Una posizione di riposo errata o la perdita di marcatori può generare falsi massimi.

#nota("Convenzioni diverse")[La p. 27 di 05 usa $hat(D)-hat(D)_0$ con massimo e soglia positiva. Il codice usa `density_at_rest - density`. A p. 12 si cerca invece una zona a bassa densità. Per replicare una stima occorre dichiarare versione, segno, scala e curva di taratura.]
*Derivazione ricostruita.* Si può controllare il calcolo locale della divergenza senza misurare una forza. Nei punti vicini si scrive $u_i approx a_0+a_1 (x_i-x_0)+a_2 (y_i-y_0)$ e analogamente per $v_i$ con coefficienti $b$. La matrice ha una riga $[1,x_i-x_0,y_i-y_0]$ per vicino. Si stimano le due terne ai minimi quadrati e si legge $a_1+b_2$. Cinque punti allineati non bastano a dare rango tre. La condizione sul numero di vicini e quella sulla geometria sono distinte.

Si confronti questo calcolo con @lk. Lì ogni riga contiene gradienti di luminosità e si stima un’unica traslazione. Qui i dati sono già vettori di moto e si stima come cambiano nello spazio. Una traslazione uniforme ha traccia nulla, anche con velocità elevata. Un campo radiale $u=a(x-x_0)$, $v=a(y-y_0)$ ha traccia $2a$, anche nel centro dove il moto si annulla.

Abbiamo misurato il contatto. Per farlo percepire a distanza occorre decidere quali grandezze restituire e quanta energia può immettere il dispositivo.
#ripasso

*Perché la compensazione del giunto freddo è additiva?* Si scompone l’integrale di Seebeck a un estremo comune. Si sommano tensioni con la stessa coppia di materiali.

*Che cosa cambia fra statica e transitorio?* Il valore a regime informa sulla temperatura, l’andamento iniziale contiene indizi sullo scambio termico. Una decisione rapida può perdere accuratezza.

*Perché affiancare ITS e immagine?* L’immagine corregge la superficie su cui si impone l’equilibrio. Il sensore interno conserva l’informazione sulla risultante meccanica.
