#import "../stile.typ": *
#pagebreak(weak: true)
= Forma e temperatura al contatto <cap-F>

Questo capitolo unisce due temi delle slide. Il primo riprende insieme il rilevamento intrinseco del @cap-D e quello ottico del @cap-E: la telecamera di un TacTip misura quanto si è deformata la superficie, e il sensore di forza e momento usa quella geometria per localizzare il contatto. Il secondo riguarda la temperatura: i trasduttori classici, i loro circuiti e l'uso del transitorio termico per riconoscere un materiale.

== Perché non basta una legge forza–deformazione? <sec-visco>
#fonte("05_Bianchi_Robotic Tactile Sensing_Integration_ITS_Tactip.pdf · orig. e loc. 1–8. Ciotti e altri, ICRA, 2019; Liu e altri, Autonomous Robots, 2015.")

Il rilevamento intrinseco (ITS, _Intrinsic Tactile Sensing_) riassume il contatto con un punto, una forza e un momento torcente, a partire dal torsore misurato alla base del dito. Il rilevamento estrinseco estrae invece caratteristiche della deformazione distribuita. La domanda di p. 2 è come ottenere i vantaggi di entrambi: il primo dà un modello compatto, utile in retroazione e per stimare l'attrito; il secondo vede la forma.

Per un polpastrello cedevole il @cap-D adattava un ellissoide i cui semiassi si accorciano di $Delta bold(d)=(Delta d_x,Delta d_y,Delta d_z)^T$,
$ S'(bold(c))=c_x^2/(a-Delta d_x)^2+c_y^2/(b-Delta d_y)^2+c_z^2/(c-Delta d_z)^2-1=0 , $
con la deformazione ricavata dalla forza, $bold(f)=bold(h)(Delta bold(d))$. La stima di $bold(c)$ è tanto migliore quanto più $bold(h)$ descrive il materiale. Gli elastomeri però sono *viscoelastici*: la forza dipende anche dal tempo e dalla storia. A deformazione imposta si ha _rilassamento_ (la forza cala), a forza imposta _scorrimento viscoso_ (_creep_, la deformazione cresce); carico e scarico seguono curve diverse, con energia dissipata, e il risultato dipende dalla velocità di contatto.

*Quanto conta (approfondimento con dati costruiti).* Il modello più semplice che rilassa è una molla $k_infinity$ in parallelo a una serie molla $k_1$–smorzatore. Per un gradino di affondamento $delta_0$,
$ F(t)=delta_0 (k_infinity+k_1 e^(-t\/tau)), quad tau=eta\/k_1 . $ <sls>
Con $k_infinity=1$ N/mm, $k_1="0,5"$ N/mm, $tau=2$ s e $delta_0=2$ mm la forza passa da 3 N a 2 N senza che il dito si muova. Una legge statica tarata subito dopo il contatto, $delta=F\/(k_infinity+k_1)$, leggerebbe alla fine $"1,33"$ mm invece di 2. L'errore nasce dal modello, non dal rumore.

La proposta (pp. 7–8) è misurare *la geometria direttamente*: la telecamera stima lo spostamento normale $Delta d$, che entra nella superficie
$ S'(bold(c))=c_x^2/(a-Delta d)^2+c_y^2/(b-Delta d)^2+c_z^2/(c-Delta d)^2-1 . $ <ell-ottico>
Non serve un modello elastico e la stima non dipende dalla storia del carico. Due precisazioni. Ponendo $Delta d_x=Delta d_y=Delta d_z=Delta d$ si sottrae la stessa lunghezza ai tre semiassi, non la stessa frazione: con $c="4,74"$ mm e $a="15,11"$ mm, 2 mm valgono il 42% del primo e il 13% del secondo. E «indipendente dalla storia» vale per la relazione geometrica; resta da verificare che la relazione immagine–spostamento, tarata a una certa velocità, non cambi.

#ill("f-ellissoide", 90%, [Ellissoide con i semiassi ridotti della deformazione misurata otticamente. Fonte 05, p. 7.]) <fig-f-ellissoide>

#ill("f-supporto", 95%, [Supporto in ABS stampato in 3D che unisce schermo del TacTip e sensore forza/momento. Fonte 05, p. 4.]) <fig-f-supporto>

#ill("f-catena", 100%, [Catena completa: elaborazione e inseguimento dei perni, densità gaussiana, stima di $Delta d$, soluzione ITS in forma chiusa. Fonte 05, p. 13 (Marcello e altri, MED, 2025).]) <fig-f-catena>

La @fig-f-catena va letta da sinistra: le immagini alimentano l'inseguimento dei centri; i centri producono una mappa di densità; la sua variazione rispetto al riposo dà punto, regione e un indice di volume; una taratura converte l'indice in $Delta d$; il solutore del @cap-D riceve $Delta d$ e il torsore e restituisce $bold(c)$ e l'intensità del momento torcente.

== Come si trovano i marcatori? <sec-hough>
#fonte("05 · orig. e loc. 14–25. Duda e Hart, Communications of the ACM, 1972.")

L'algoritmo inizia con la trasformata di Hough per cerchi sul primo fotogramma e poi insegue i centri con Lucas–Kanade (@lk). Dopo conversione in grigio e filtraggio si estraggono $N$ pixel di bordo $(u_i,v_i)$: $N$ conta i pixel, non i marcatori. Un cerchio ha tre parametri $(a,b,r)$ e un pixel di bordo è compatibile con tutti i cerchi che soddisfano
$ (u_i-a)^2+(v_i-b)^2=r^2, quad a=u_i-r cos theta, quad b=v_i-r sin theta . $ <hough>
La prima relazione, letta nello spazio $(a,b,r)$, è un cono con vertice in $(u_i,v_i,0)$ (@fig-f-cono); tagliato a raggio fisso è una circonferenza di possibili centri.

#ill("f-cono", 62%, [Ogni pixel di bordo è compatibile con un cono di cerchi nello spazio dei parametri. Fonte 05, p. 19.]) <fig-f-cono>

Si discretizza lo spazio in un *accumulatore* $A(a,b,r)$, inizializzato a zero; ogni pixel incrementa di uno tutte le celle compatibili (@fig-f-voti). I pixel dello stesso bordo si concentrano nella stessa cella, mentre i voti spuri si disperdono. Si accettano i massimi locali con sostegno sufficiente e se ne conservano i centri.

#ill("f-voti", 80%, [Votazione nell'accumulatore tridimensionale. Fonte 05, p. 20.]) <fig-f-voti>

*Verifica numerica (pp. 22–23).* Per $(a,b,r)=(100,80,5)$ i tre pixel $P_1=(105,80)$, $P_2=(100,85)$ e $P_3=(95,80)$ soddisfano tutti l'equazione: $5^2+0^2=0^2+5^2=(-5)^2+0^2=25$. La cella riceve tre voti. Tre punti non allineati determinano un solo cerchio, e infatti solo quella cella li raccoglie tutti. I bordi reali sono irregolari, per cui i voti si distribuiscono su celle vicine e la larghezza della cella è un compromesso fra precisione e robustezza. Il costo cresce con il prodotto fra numero di pixel, raggi e angoli esplorati; OpenCV, usata nel laboratorio, impiega una variante a due stadi guidata dalla direzione del gradiente (precisazione aggiunta).

#ill("f-centri", 62%, [Dai cerchi accettati alle posizioni iniziali $(u_m^((0)),v_m^((0)))=(hat(a)_m,hat(b)_m)$. Fonte 05, p. 25.]) <fig-f-centri>

I centri dei marcatori non sono il centroide del contatto: sono $M$ punti materiali della membrana. La slide scrive «Lukas-Kanade» per Lucas–Kanade.

== Come si passa dai marcatori alla deformazione? <sec-gkd>
#fonte("05 · orig. e loc. 9–12 e 26–29. Lu e altri, IEEE/ASME Transactions on Mechatronics, 2024; Marcello e altri, 2025.")

=== La densità a nucleo gaussiano

Siano $bold(z)_m=(u_m,v_m)$ i centri inseguiti e $bold(z)=(u,v)$ un pixel. La stima di densità a nucleo gaussiano (GKD, _Gaussian Kernel Density_) è
$ hat(D)(bold(z);h)=1/M sum_(m=1)^M 1/(2pi h^2) exp(-norm(bold(z)-bold(z)_m)^2/(2h^2)) . $ <gkd>
Ogni marcatore è sostituito da una campana di deviazione standard $h$ (larghezza di banda) e integrale unitario; la media garantisce $integral.double hat(D) thin dif u dif v=1$. Ha unità px#super[−2]. La p. 11 indica come $h$ la distanza media in pixel fra perni adiacenti.

*Perché quella scelta (derivazione aggiunta).* Per marcatori su un reticolo di passo $s$ la densità è una somma periodica; la sua prima armonica lungo un asse, dopo il filtraggio gaussiano, ha ampiezza relativa $2 exp(-2 pi^2 h^2\/s^2)$. Vale circa 1,4% per $h=s\/2$, $3 dot 10^(-5)$ per $h="0,75" s$ e $5 dot 10^(-9)$ per $h=s$. Con $h$ vicino al passo la griglia scompare e restano le variazioni lente dovute al contatto; con $h$ molto maggiore anche il contatto viene spalmato.

*Perché la densità segnala il contatto.* Sotto l'oggetto la membrana si distende e i perni si allontanano. Per un piccolo campo di spostamento $bold(d)$, la conservazione del numero di punti in un elemento di area dà
$ Delta hat(D)/hat(D) approx -nabla dot bold(d) . $ <dens-div>
È lo stesso legame fra area e divergenza di @div, visto dalla densità: un'espansione del 10% in area riduce la densità di circa il 9%.

=== Punto, regione e volume

La p. 12 definisce la regione $R$ come la più grande zona connessa con densità sotto soglia, il centro come il pixel di densità minima, lo spostamento del contatto come distanza fra i centri di due fotogrammi consecutivi. La p. 27 lavora invece sulla variazione rispetto a una mappa $hat(D)_0$ acquisita senza deformazione (@fig-f-gkd):
$ (u^*,v^*)=arg max (hat(D)-hat(D)_0), quad R={hat(D)-hat(D)_0>T}, quad V=integral.double_R Delta hat(D) thin dif u dif v, quad Delta d=h(V) . $ <voxel>
Qui $h(dot)$ è la curva di taratura, omonima ma diversa dalla larghezza di banda.

#ill("f-gkd", 100%, [Dai centri alla densità e alle tre uscite: punto, regione e «volume di deformazione». Fonte 05, p. 27.]) <fig-f-gkd>

#nota("Due incongruenze da conoscere")[Primo, il segno: se il contatto *dirada* i perni, come dice p. 12, la variazione da massimizzare è $hat(D)_0-hat(D)$, non $hat(D)-hat(D)_0$; il codice del laboratorio usa la prima. Secondo, la scala: con $hat(D)$ normalizzata come in @gkd si ha sempre $V<=1$, mentre la taratura di p. 31 arriva a $V approx 7$. L'indice usato negli esperimenti ha quindi un fattore di scala non scritto nella slide. Il codice moltiplica $hat(D)$ per $M dot 15^2$ (15 pixel per millimetro) e divide la somma per $15^2$: in quel caso $V=M sum_R Delta hat(D)$ si legge come «numero di marcatori mancanti» nella regione.]

== Quanto è accurata la localizzazione? <sec-its-risultati>
#fonte("05 · orig. e loc. 30–35. Marcello e altri, 2025.")

=== Taratura

Un robot preme il centro del TacTip in dodici indentazioni fino a 4 mm; immagini a 30 Hz e profondità a 20 Hz (i due flussi vanno sincronizzati). I dati $(V,Delta d)$ sono adattati con una legge di potenza,
$ Delta d="0,86894" V^("0,6179") quad ["mm"], quad R^2="0,9967" . $ <potenza>

#ill("f-taratura", 72%, [Spostamento della superficie (mm) in funzione del volume di deformazione; punti sperimentali e legge di potenza. Fonte 05, p. 31.]) <fig-f-taratura>

Nella @fig-f-taratura la pendenza diminuisce al crescere di $V$: gli stessi marcatori mancanti in più valgono meno millimetri quando il contatto è già ampio. Per un contatto di raggio $a$ e profondità $delta$ il volume spostato cresce come $a^2 delta$, con $a^2$ proporzionale a $delta$ per forme paraboliche, quindi $delta prop V^(1\/2)$; l'esponente misurato, 0,62, è dello stesso ordine (analogia geometrica aggiunta, non una dimostrazione). *Esempio.* Per $V=4$ si ha $Delta d approx "2,05"$ mm, con sensibilità locale $dif Delta d\/dif V="0,6179" Delta d\/V approx "0,32"$ mm per unità. La curva supera di poco 2,8 mm al valore massimo osservato: il grafico non raggiunge i 4 mm citati per le indentazioni, forse perché spostamento della superficie misurato e corsa del robot non coincidono, ma la slide non lo chiarisce.

=== Prove di localizzazione

#ill("f-prova", 95%, [Robot, protocollo e geometria del polpastrello: semiassi $a="15,11"$, $b="18,49"$, $c="4,74"$ mm. Fonte 05, p. 30.]) <fig-f-prova>

Il robot, controllato in posizione, preme verticalmente in cinque punti A–E a 2, 3 e 4 mm, mantiene il contatto 10 s e il centroide è stimato a 50 Hz. La slide scrive «tre diverse posizioni» ma ne elenca e ne mostra cinque: le tre sono le profondità. Il «Least Square Error 0,308» è lo scarto del fit dell'ellissoide, senza unità dichiarate.

#ill("f-errori", 100%, [Norma dell'errore del centroide (mm) per le quindici combinazioni posizione–profondità e posizioni stimate sulla superficie. Fonte 05, p. 32.]) <fig-f-errori>

In @fig-f-errori l'asse orizzontale indica punto e livello, quello verticale l'errore. Le scatole rappresentano mediana e quartili, anche se il titolo parla di media e deviazione standard. Le mediane stanno sotto 2 mm; C1 è il caso peggiore (circa 1,6 mm, con baffi oltre 2). Al terzo livello (4 mm) i valori scendono intorno o sotto 1 mm, probabilmente perché un contatto più profondo cambia più nettamente la densità (interpretazione). «Sempre sotto 2 mm in media» non è un limite su ogni campione. La taratura è fatta solo al centro e le prove sono verticali e senza scorrimento: l'estensione a contatti obliqui resta da verificare.

== Come misura una termocoppia? <sec-seebeck>
#fonte("06_Temperature Sensors.pdf · orig. e loc. 1–20.")

=== Effetto Seebeck

La deformazione informa sulla meccanica, non sullo scambio di calore. In un conduttore omogeneo con estremi a temperature diverse nasce una forza elettromotrice
$ V_12=integral_(T_1)^(T_2) sigma(T) dif T , $
con $sigma$ il coefficiente di Seebeck (V/K), proprietà del materiale. In un solo metallo chiuso su sé stesso gli integrali di andata e ritorno si annullano. Con due metalli $M_1,M_2$ uniti in un giunto di misura a $T_C$ e aperti sui giunti di riferimento a $T_F$, percorrendo il circuito,
$ E(T_C,T_F)=integral_(T_F)^(T_C) (sigma_2-sigma_1) dif T=E(T_C,0)-E(T_F,0) . $ <seebeck>
L'uguaglianza segue dalla sola additività degli integrali: $integral_(T_F)^(T_C)=integral_0^(T_C)-integral_0^(T_F)$. La tensione non nasce «nel giunto» ma lungo i tratti attraversati dal gradiente di temperatura; per questo conta l'omogeneità dei fili.

*Perché il rame dello strumento non disturba.* I due collegamenti in rame vanno da $T_F$ a $T_L$: percorsi in versi opposti, danno $plus.minus integral_(T_F)^(T_L) sigma_"Cu" dif T$ e si cancellano, *a patto che i due giunti di riferimento siano alla stessa temperatura* (@fig-f-circuito). È la legge dei metalli intermedi.

#ill("f-circuito", 85%, [Giunto di misura, giunti di riferimento a $T_F$, fili di rame e strumento a $T_L$. Fonte 06, p. 9.]) <fig-f-circuito>

=== Compensazione del giunto freddo

Le tabelle normalizzate riportano la caratteristica statica $E(T,0)$, riferita a 0 °C, approssimativamente lineare. Immergendo i giunti di riferimento in acqua e ghiaccio si legge direttamente $V_"ACQ"=E(T_C,0)$. In pratica si lascia $T_F$ libera, la si misura con un altro sensore e si compensa via software:
$ E(T_C,0)=V_"ACQ"+E(T_F,0) . $ <cjc>

*Esempio delle pp. 16–19, tipo J.* Con $T_F=30$ °C la tabella dà $E(30,0)="1,536"$ mV. Si misura $V_"ACQ"="17,994"$ mV; la somma è $"19,530"$ mV, a cui corrisponde $T_C=358$ °C. *L'ordine delle operazioni conta*: convertire prima 17,994 mV in temperatura (circa 330 °C secondo le tabelle di riferimento, dato esterno alle slide) e poi sommare 30 °C darebbe circa 360 °C. Si sommano tensioni, non temperature. La sensibilità media è $"19,530"\/358 approx "54,6"$ µV/°C: un errore di 0,1 mV vale circa 2 °C.

I cavi di compensazione che portano il segnale a una morsettiera devono avere proprietà termoelettriche compatibili con la coppia; purezza e resistenza alle alte temperature ne determinano il costo.

== Quale termocoppia scegliere? <sec-tc-scelta>
#fonte("06 · orig. e loc. 21–30.")

La panoramica indica campo da −200 a 2750 °C, uscita da −10 a 50 mV, sensibilità 10–50 µV/°C, costo basso e idoneità ad ambienti ostili; i limiti sono accuratezza da circa 0,1 a 4 °C, disomogeneità dei materiali, linearizzazione su campi ampi e lentezza introdotta da guaine e pozzetti. La costruzione decide la dinamica: il giunto _isolato_ è separato elettricamente dalla guaina e risponde più lentamente; quello _a massa_ è saldato alla guaina e scambia meglio; quello _esposto_ è il più rapido ma inadatto a mezzi corrosivi o in pressione.

#figure(table(columns:(.5fr,1.6fr,1fr,1fr),
table.header([Tipo],[Coppia],[Normale, °C],[Esteso, °C]),
[J],[ferro / costantana],[−100…750],[−200…1100],
[K],[chromel / alumel],[0…1100],[−100…1370],
[E],[chromel / costantana],[−150…500],[−200…1000],
[T],[rame / costantana],[−200…300],[−230…400],
[B],[Pt80Rh20 / Pt94Rh6],[600…1650],[100…820],
[S],[Pt90Rh10 / Pt],[550…1500],[0…1700],
[R],[Pt90Rh13 / Pt],[550…1500],[0…1700],
[N],[nicrosil / nichel],[0…1300],[—]),
caption:[Coppie e campi riportati alla p. 25 (IEC, ANSI, DIN, ISA). Trascrizione fedele, con le riserve della nota seguente.]) <tab-tc>

#nota("Errori probabili nella tabella")[«Pt90Rh13» somma a 103: il tipo R è platino–rodio al 13%, cioè Pt87Rh13. Il tipo B nella norma IEC 60584 è Pt70Rh30/Pt94Rh6, non Pt80Rh20 (conoscenza esterna, da verificare sulla norma). Per B l'intervallo «esteso» 100–820 °C non contiene quello normale: è incoerente e non va usato.]

Il tipo J è economico e sensibile ma di accuratezza media; il K resiste all'ossidazione; il T è accurato e adatto alle basse temperature, e nelle misure differenziali (due giunti di misura contrapposti) rende superflua la correzione di riferimento.

#ill("f-caratteristiche", 88%, [Caratteristiche statiche $E(T_C,0)$ in mV per J, K e T: ricostruzione schematica dichiarata dalla slide. Fonte 06, p. 30.]) <fig-f-caratteristiche>

Nella @fig-f-caratteristiche J ha la pendenza maggiore fra J e K su quasi tutto il campo; le curve passano per l'origine e non sono rette. J raggiunge 70 mV a 1200 °C, oltre i 50 mV citati nella panoramica.

== Come si legge una termoresistenza? <sec-rtd>
#fonte("06 · orig. e loc. 31–42.")

Una RTD (_Resistance Temperature Detector_) sfrutta l'aumento della resistività dei metalli. Per un filo di lunghezza $L$ e sezione $A$, con $R_0=R(0 degree"C")$,
$ R(T)=rho(T) L/A approx R_0 (1+alpha_1 T+alpha_2 T^2+alpha_3 T^3) . $ <rtd>
La sensibilità è modesta ma la linearità buona. Per una Pt100 la slide indica $R_0=100$ Ω e circa 0,392 Ω/°C, arrotondati a 0,4; i campi sono −180…800 °C (la sigla «DIN 4376» è presumibilmente DIN 43760), −180…650 °C (JIS), −45…315 °C per il nichel da 120 Ω, −20…250 °C per il rame. Sono riportate accuratezze da ±0,0006 a 0,1 °C e derive di 0,0025 °C/anno, sotto 0,1 °C/anno per i componenti industriali. Limiti: risposta lenta, fragilità a urti e vibrazioni, autoriscaldamento. Materiali: platino (il più comune e costoso), tungsteno, rame per campi bassi, nichel (economico, non lineare) e sue leghe; il filo è sostenuto da ceramica o dischi isolanti dentro una guaina.

*Approfondimento.* La norma IEC 60751 assume $alpha="0,00385"$ /°C (0,385 Ω/°C), mentre 0,392 corrisponde alla vecchia caratteristica JIS: la taratura va scelta secondo il sensore. Fino a 0 °C e sopra basta il secondo grado, $R=R_0(1+A T+B T^2)$, invertibile come
$ T=(-A+sqrt(A^2-4 B (1-R\/R_0)))/(2 B) , $
con $A="3,9083" dot 10^(-3)$ e $B=-"5,775" dot 10^(-7)$. A 500 °C si ottiene $R approx 281$ Ω.

=== Il ponte di Wheatstone

Con un voltmetro di impedenza infinita le due diramazioni sono partitori indipendenti. Con la numerazione di p. 37,
$ V_0=V_S (R_3/(R_2+R_3)-R_4/(R_1+R_4)), quad V_0=0 <=> R_1 R_3=R_2 R_4 . $
La slide scrive $V_S$ accanto al solo primo termine: senza parentesi l'espressione sottrarrebbe un numero puro a una tensione. Per la RTD si mettono due resistori uguali $R$ in alto, la sonda $R(T)$ e un resistore $R_S=R(T_0)$ in basso (@fig-f-ponte):
$ E(T)=V_"AL" (R(T)/(R+R(T))-R_S/(R+R_S))=V_"AL" (R thin Delta R)/((R+R(T))(R+R_S)), quad Delta R=R(T)-R_S . $ <pontertd>
La seconda forma si ottiene a denominatore comune: $R(T)(R+R_S)-R_S (R+R(T))=R(R(T)-R_S)$. La slide usa $E approx V_"AL" Delta R\/(R+R_S)$, che richiede in più $R\/(R+R(T)) approx 1$, cioè $R>>R(T)$.

#ill("f-ponte", 42%, [Ponte con sonda $R(T)$ e resistore di bilanciamento $R_S$. Fonte 06, p. 39.]) <fig-f-ponte>

*Esempio di p. 41.* Campo 0–500 °C, $R_S=100$ Ω, $V_"AL"=24$ V, $R=24$ kΩ: la corrente è $24\/(24000+100) approx 1$ mA. Con $Delta R(500) approx 200$ Ω la formula approssimata dà 199 mV e sensibilità media $approx 4 dot 10^(-4)$ V/°C. Con il valore della caratteristica quadratica, $R(500)=281$ Ω, @pontertd dà 178 mV: l'arrotondamento di $Delta R$ pesa più dell'approssimazione del ponte, che a parità di $Delta R$ vale circa l'1%. La nota «alta resistenza termica» della slide è poco chiara; il contesto suggerisce resistenze di ponte elevate.

=== Autoriscaldamento

La corrente dissipa $P=R(T) I^2$ nel sensore, che si porta sopra la temperatura del mezzo di
$ Delta T approx R(T) I^2/D , $ <auto>
con $D$ coefficiente di dissipazione (80–100 mW/°C nell'esempio). Per 100 Ω e 1 mA: $P="0,1"$ mW e $Delta T approx "0,001"$ °C. Con 10 mA sarebbe cento volte maggiore, circa 0,1 °C. L'errore cresce col quadrato della corrente, mentre il segnale solo linearmente: in aria ferma o in un dito isolato $D$ è molto minore, e va stimato nel montaggio reale.

*Fili di collegamento (approfondimento).* In una misura a due fili la resistenza dei cavi si somma alla sonda: 1 Ω in totale equivale a circa 2,6 °C per una Pt100. I collegamenti a tre o quattro fili servono a cancellarla.

== Che cosa distingue un termistore? <sec-termistori>
#fonte("06 · orig. e loc. 43–47.")

Il termistore è un dispositivo a semiconduttore o ossido metallico con forte dipendenza $R(T)$: nel tipo NTC la resistenza diminuisce con la temperatura, nel PTC aumenta. La slide indica un coefficiente del 3–5%, risoluzione intorno a 0,01 °C, accuratezza circa 0,1 °C fra 0 e 100 °C e campo −50…250 °C. È meno stabile di una RTD e si autoriscalda.

#nota("Sul coefficiente")[La formula di p. 44, $(Delta R\/R)\/(Delta T\/T)$, è un'elasticità adimensionale. Il valore 3–5% è invece tipico del coefficiente $alpha_T=(1\/R) dif R\/dif T$, in K#super[−1]. Le due grandezze differiscono del fattore $T$ in kelvin, circa 300.]

La caratteristica si inverte con l'equazione di Steinhart–Hart, $T$ in kelvin,
$ 1/T=A+B ln R+C (ln R)^3 . $ <steinhart>
I tre coefficienti si ottengono da tre coppie $(T_i,R_i)$: l'equazione è *lineare* in $(A,B,C)$. Con $C=0$ si ritrova il modello a parametro $beta$ (approfondimento),
$ R(T)=R_25 exp(beta (1/T-1/T_25)), quad alpha_T=-beta/T^2 . $ <beta>
*Esempio costruito.* Con $R_25=10$ kΩ e $beta=3950$ K si hanno circa 33,6 kΩ a 0 °C, 3,59 kΩ a 50 °C e 698 Ω a 100 °C; a 25 °C $alpha_T=-"4,4"$%/K. In un partitore da 3,3 V con 10 kΩ verso l'alimentazione e NTC verso massa l'uscita è $"1,650"$ V a 25 °C e scende di circa 37 mV/°C: un convertitore a 12 bit (0,8 mV per livello) risolve circa 0,02 °C, rumore permettendo.

#ill("f-termistori", 100%, [A sinistra resistenza in scala logaritmica (la tacca $n$ indica $10^n$ Ω) per due modelli; a destra NTC da 100 Ω, 1 kΩ e 5 kΩ a 25 °C confrontati con una Pt100. Curve schematiche. Fonte 06, p. 46.]) <fig-f-termistori>

Nella @fig-f-termistori le NTC variano di ordini di grandezza mentre il platino è una retta quasi piatta: è il compromesso fra sensibilità e linearità.

#figure(table(columns:(.9fr,1.2fr,1.2fr,1.2fr),
table.header([],[Termocoppia],[RTD],[Termistore]),
[Uscita],[tensione, cresce col salto termico],[resistenza crescente],[resistenza decrescente (NTC)],
[Pregi],[autogenerante, semplice, robusta, economica],[stabile, accurata, lineare],[sensibile, rapido, misura a due fili],
[Limiti],[non lineare, uscita piccola, serve il riferimento],[costo, bassa resistenza, autoriscaldamento],[non lineare, campo limitato, autoriscaldamento]),
caption:[Confronto. Fonte 06, p. 47.]) <tab-temperatura>

== Perché un robot dovrebbe sentire il calore? <sec-termo-robot>
#fonte("07_Tactile Sensors for Robotics and Advanced Human Machine_partIII_Thermosensation.pdf · orig. e loc. 1–10. Lumpkin e Caterina, Nature, 2007; Neto e altri, Advanced Science, 2022.")

Nella pelle le terminazioni di neuroni con corpo cellulare nei gangli trigeminali e delle radici dorsali traducono gli stimoli in potenziali d'azione. Le fibre Aβ, Aδ e C si distinguono per mielinizzazione e velocità di conduzione; sottopopolazioni C e Aδ termosensibili codificano intervalli diversi di temperatura cutanea. La slide indica per i mammiferi una discriminazione da circa −10 °C a 60 °C. Il tatto unisce informazione meccanica e termica.

In robotica la percezione termotattile permette di riconoscere materiali, discriminare temperature e reagire a stimoli dolorosi, cose difficili con la sola visione; rispetto alle termocamere evita l'incrocio termico (oggetti diversi alla stessa temperatura apparente), la dispersione della radiazione e i riflessi.

#ill("f-riflesso", 82%, [Zone termiche e riflessi di ritrazione in una pelle elettronica: temperatura (°C) nel tempo (s). Fonte 07, p. 3, da Neto e altri, 2022.]) <fig-f-riflesso>

La difficoltà è costruire sensori *cedevoli*, compatibili con mani morbide. Le slide confrontano le alternative: dispositivi a nanofili (sensibili, fabbricazione complessa); pelli elettroniche termorecettive (misura distribuita e riflessi, processi specializzati); reticoli di Bragg in fibra (FBG), in cui temperatura e dilatazione spostano la lunghezza d'onda riflessa $lambda_B=2 n_"eff" Lambda$ (alta risoluzione e isolamento elettrico, interrogazione complessa); materiali termocromici (indicazione visiva semplice, degradazione e nessuna uscita elettrica); idrogel conduttivi (sensibili a deformazione e temperatura, con evaporazione del solvente).

#ill("f-fbg", 92%, [Principio del reticolo di Bragg: la variazione di temperatura sposta il picco riflesso di $Delta lambda_B$. Fonte 07, p. 7.]) <fig-f-fbg>

La risposta resistiva di un idrogel a *entrambe* le grandezze è elencata come pregio, ma significa anche sensibilità incrociata: una sola resistenza non separa due cause.

=== Ionogel e alimentazione alternata

Un *ionogel* trattiene un liquido ionico in una rete polimerica: conduce per ioni, come un liquido, e si comporta meccanicamente da solido. In corrente continua gli ioni si accumulano agli elettrodi, con polarizzazione e reazioni di ossidoriduzione. In alternata il moto si inverte periodicamente e l'effetto si riduce.

*Un modello minimo (approfondimento).* Resistenza del materiale $R$ in serie con la capacità di doppio strato $C$ degli elettrodi. A un gradino continuo $V$ la corrente è $i(t)=(V\/R) e^(-t\/(R C))$: picco e decadimento, come nella @fig-f-corrente (E). A pulsazione $omega$ l'impedenza è $Z=R+1\/(j omega C)$ e per $omega R C >>1$ si riduce a $R$, che è la grandezza che dipende dalla temperatura.

== Che cosa misura il sensore a ionogel? <sec-ionogel>
#fonte("07 · orig. e loc. 11–21. Migliorini, Marcello, Bianchi e altri, 2026; 07a, p. 1.")

#ill("f-ionogel", 92%, [Preparazione per colata da soluzione (PVA, PVP e lattato di colina) e degradazione in soluzione salina tamponata in pochi minuti. Fonte 07, p. 11.]) <fig-f-ionogel>

Il materiale è preparato sciogliendo in acqua alcol polivinilico, polivinilpirrolidone e lattato di colina e lasciando evaporare il solvente. È «transitorio» perché si degrada in soluzione: un pregio ambientale che impone incapsulamento in uso.

=== Proprietà meccaniche ed elettriche

Le prove di trazione riportano allungamento $(55 plus.minus 10)$% e modulo elastico $("3,3" plus.minus "1,1") dot 10^5$ Pa. Il grafico a rottura è coerente: decine di kPa per qualche decina di percento di deformazione.

#ill("f-trazione", 55%, [Sforzo (kPa) in funzione della deformazione (%) fino a rottura per diversi provini. Fonte 07, p. 12.]) <fig-f-trazione>

#ill("f-corrente", 100%, [(D) corrente con gradini di tensione alternata a 1 kHz; (E) stessi gradini in continua; (F) caratteristica corrente–tensione. Fonte 07, p. 13.]) <fig-f-corrente>

In @fig-f-corrente la risposta alternata è a gradini stabili; la continua mostra a ogni gradino un picco seguito da deriva su tempi di centinaia di secondi, quindi la lettura dipende dall'istante. La caratteristica in alternata è quasi lineare, quella in continua ha una soglia e curvatura.

#ill("f-resistenza", 100%, [(G) variazione relativa di resistenza per gradini da ambiente a 70 °C e ritorno; (H) cicli a 7 °C; (J) valori in funzione della temperatura. Fonte 07, p. 14.]) <fig-f-resistenza>

$Delta R\/R_0$ cala riscaldando (comportamento di tipo NTC, dovuto alla maggiore mobilità ionica) e sale raffreddando; in (J) passa da circa $+70$% a 7 °C a circa $-85$% a 60–70 °C, con pendenza che si riduce alle alte temperature. Dopo il ciclo (G) non torna esattamente a zero.

=== Caratterizzazione statica e dinamica

#ill("f-caratt", 62%, [Dispositivo e caratterizzazione: curve statiche, rumore, transitori, ripetibilità e sensibilità alla forza. Fonte 07, p. 15.]) <fig-f-caratt>

La slide riporta risposta reversibile fra −22 e 56 °C (ampiezza 78 °C), uscita a fondo scala 1,4 V, sensibilità 25 mV/°C, risoluzione teorica circa 0,1 °C, isteresi sotto 2 °C (il grafico indica un massimo di circa 1 °C), sensibilità incrociata alla pressione sotto 0,05 °C/N, assestamento in 30–40 s. *Controlli.* Un rumore di circa 2 mV diviso 25 mV/°C dà 0,08 °C, coerente con la risoluzione; una variazione di 1 mV/N corrisponde a 0,04 °C/N. La sensibilità media sull'intero campo, $"1,4"\/78 approx 18$ mV/°C, è minore di quella locale: la caratteristica è curva (polinomio di quarto grado).

== Come si riconosce un materiale dal transitorio? <sec-materiali>
#fonte("07 · orig. e loc. 16–21.")

=== Il principio fisico (approfondimento)

Quando due corpi a $T_s$ e $T_o$ si toccano, l'interfaccia assume, per corpi semi-infiniti, la temperatura
$ T_c=(e_s T_s+e_o T_o)/(e_s+e_o), quad e=sqrt(k rho c_p) , $ <effusivita>
con $e$ *effusività termica*. Il materiale con $e$ maggiore impone la propria temperatura. Con valori indicativi $e approx 24000$ (alluminio), 1400 (vetro), 400 (legno) e 570 (silicone) in unità SI, un sensore a 22 °C su oggetti a 7 °C si porterebbe subito a circa 7,4, 11,3 e 15,8 °C. A parità di temperatura dell'oggetto, il transitorio contiene quindi informazione sul materiale. Il sensore reale ha spessore finito: conviene pensare anche a una risposta del primo ordine,
$ tau (dif T)/(dif t)+T=T_c , quad T(t)=T_c+(T(0)-T_c) e^(-t\/tau) . $
L'assestamento entro il 2% richiede circa $4 tau$: i 30–40 s misurati corrispondono a $tau$ di 8–10 s. La derivata iniziale, $(T_c-T(0))\/tau$, è disponibile molto prima del regime.

#ill("f-transitori", 88%, [(A) uscita in V al contatto con alluminio, vetro e legno a 7 °C; (B) derivata prima. Fonte 07, p. 16.]) <fig-f-transitori>

Nella @fig-f-transitori il legno (arancio) sale più lentamente e ha il picco di derivata circa dimezzato; l'alluminio (grigio) raggiunge i valori più alti. I picchi di derivata di alluminio e vetro sono invece quasi uguali: la sola derivata massima non li separa, serve l'andamento completo. La tensione *cresce* al freddo, coerentemente con l'aumento di resistenza. La derivata va calcolata dividendo per il tempo trascorso, non per il numero di campioni.

=== Classificazione sulla SoftHand

Integrato nella Pisa/IIT SoftHand, il sensore stima la temperatura con errore medio $"0,69" plus.minus "0,602"$ °C e RMSE 0,90 °C. I due dati sono coerenti: $sqrt("0,69"^2+"0,602"^2) approx "0,92"$.

#ill("f-materiali", 92%, [Matrice di confusione per alluminio, legno, plastica e vetro (30 prove ciascuno) e segnali con le derivate. Fonte 07, p. 19.]) <fig-f-materiali>

La diagonale della @fig-f-materiali vale 30, 30, 22 e 24: $106\/120="88,33"$%, il valore dichiarato. Gli unici errori scambiano plastica e vetro (8 e 6 casi), materiali di effusività relativamente vicina rispetto agli altri. Con soli 5 s di segnale l'accuratezza scende al 72,5%. Il tempo di inferenza, $"3,76" plus.minus "2,75"$ ms, riguarda il calcolo e non l'acquisizione, che dura secondi. Qui la tensione *decresce* durante il contatto, al contrario della prova a 7 °C: il sensore si sta scaldando.

Restano una deriva equivalente di circa 3 °C su più giorni, che richiede ricalibrazione, e la dipendenza da forma, massa e temperatura iniziale. Le prospettive indicate sono miniaturizzazione, cariche termoconduttive, riscaldamento attivo per standardizzare la temperatura di partenza e prove con oggetti diversi.

== Laboratorio del 23 novembre <sec-lab-23>
#fonte("Appunti_Utili/07a_Sensori_Tattili: README, pacchetto tactip_processing (esercitazione e soluzione), video forniti. Teoria: 05, pp. 9–29.")

*Obiettivo.* Costruire in ROS 2 la catena dal video del TacTip a densità, punto di contatto, deformazione e mappe di divergenza.

*Architettura.* `video_manager` pubblica i fotogrammi su `/camera`; `image_processing` li elabora, rileva i marcatori con Hough, li insegue con LK e pubblica `/markers` (all'avvio anche `/markers_at_rest`, dal primo fotogramma); `gaussian_kernel` calcola densità, regione, punto e deformazione; `divergence` calcola la divergenza in tre modi; `image_viewer` mostra le finestre. Il launch passa a `video_manager` una scala 0,5.

*Elaborazione (ramo `deep`, predefinito).* Ridimensionamento a 640 pixel di larghezza, conversione LAB, correzione gamma 0,4, filtro mediano 5 × 5, soglia di Otsu, sfondo bianco fuori dalla maschera circolare; Hough con raggi 1–5 pixel, distanza minima 12, soglia dell'accumulatore 4. I marcatori sono rilevati di nuovo ogni 10 s.

*Densità e contatto.* $h=15$ pixel (1 mm), scala $M dot 15^2$, soglia 0,1 su $hat(D)_0-hat(D)$, punto nel massimo. La deformazione predefinita (`fit.type = quadratic`, $y=a x+b x^2$) è $Delta d=-"0,2112" V+"4,1014" V^2$, diversa dalla legge di potenza @potenza.

*Divergenza.* `hs`: flusso denso a metà scala con $a="0,5"$, 50 iterazioni e partenza dal campo precedente, divergenza a differenze centrate con divisore 2 (qui corretto, a differenza del codice del 10 novembre). `lk` e `markers`: per ogni punto, fra i vicini entro 60 pixel (almeno 5) si adatta un campo affine
$ u approx a_0+a_1 Delta x+a_2 Delta y, quad v approx b_0+b_1 Delta x+b_2 Delta y, quad nabla dot bold(Phi)=a_1+b_2 , $ <affine>
ai minimi quadrati. La parte costante assorbe la traslazione, che non ha divergenza. Servono vicini non allineati, altrimenti la matrice ha rango minore di tre. Nel metodo `hs` la media con segno su tutto il campo è prossima a zero perché il flusso si annulla al bordo: è la mappa a informare.

*Che cosa va completato.* La cartella `esercitazione` contiene versioni da completare di `image_processing` e `divergence` (chiamate lasciate in bianco, moduli da importare) e una versione ridotta di `gaussian_kernel`; `soluzione` contiene il riferimento risolto.

=== Prova riprodotta

Per questa revisione i passi di elaborazione, Hough, LK e densità sono stati *riscritti in uno script senza ROS* con gli stessi parametri e applicati ai video forniti; non è stata eseguita la pipeline originale né provato il sensore. Su `video_prova.mp4` (110 fotogrammi a circa 30 Hz) si rilevano 127 marcatori con passo mediano di 20 pixel, quindi $h\/s="0,75"$.

#figure(table(columns:(1fr,1fr,1.4fr,1.4fr),
table.header([Fotogramma],[$V$],[$Delta d$ predefinita, mm],[$Delta d$ con @potenza, mm]),
[11],[0,89],[3,0],[0,81],
[21],[6,4],[169],[2,8],
[31],[13,7],[767],[4,4],
[41],[21,4],[1882],[5,8]),
caption:[Valori ottenuti dalla replica sul video fornito. Dal fotogramma 51 il contatto è rilasciato e $V=0$.]) <tab-lab23>

La legge quadratica predefinita dà valori *fisicamente impossibili* per un dito spesso pochi millimetri. I suoi coefficienti appartengono evidentemente a un indice $V$ con un'altra scala o a un altro montaggio; il materiale non permette di stabilirlo. Anche la legge di potenza, oltre $V approx 7$, è un'estrapolazione fuori dal campo di taratura. Sul secondo video, `tactip_3.mp4`, con gli stessi parametri Hough trova solo 17 cerchi e $V$ resta sotto 0,4: il rilevamento va regolato prima di interpretare i numeri.

#nota("Altri due punti del codice")[`camera2body` usa come valori predefiniti $f_x=f_y=1$, e il launch non li sostituisce: le coordinate $x,y$ pubblicate su `/contact/poc_body` non sono millimetri finché non si inseriscono le focali calibrate in pixel. Inoltre l'integrale di densità moltiplica per `resolution` anziché per il suo quadrato; con il valore predefinito 1 non ha effetto.]

*Procedura suggerita e controlli.* Visualizzare cerchi e tracce prima di tutto; verificare che a riposo $V=0$; premere al centro e controllare che $hat(D)$ *diminuisca* nel punto di contatto; ritarare $Delta d=h(V)$ con profondità note; confrontare le tre divergenze sullo stesso fotogramma. *Domanda tipica:* perché un marcatore perso produce un falso contatto? Perché toglie una campana dalla densità e crea localmente una diminuzione.

Abbiamo misurato il contatto. Per farlo percepire a distanza occorre decidere quali grandezze restituire e quanta energia può immettere il dispositivo: è il tema del @cap-G.

== Preparazione all'esame orale

=== Che cosa saper esporre, ricostruire e disegnare

Concetti: viscoelasticità e ITS morbido, Hough, densità a nucleo, taratura, Seebeck e giunto freddo, RTD, NTC e PTC, ponte, autoriscaldamento, ionogel, eccitazione alternata, riconoscimento termico. Formule: @ell-ottico, @hough, @gkd, @voxel, @seebeck, @cjc, @rtd, @pontertd, @auto, @steinhart. Dimostrazioni: compensazione del giunto freddo, cancellazione dei fili di rame, uscita esatta del ponte, riduzione di densità per espansione. Figure: catena TacTip–ITS, cono e accumulatore, circuito della termocoppia, ponte, curve NTC contro Pt100, transitori.

=== Errori concettuali frequenti

- Pensare che la misura ottica tolga ogni taratura: toglie il modello elastico, non la relazione immagine–spostamento.
- Confondere $N$ pixel di bordo con $M$ marcatori, o $h$ banda con $h$ curva di taratura.
- Sommare temperature invece di tensioni nel giunto freddo.
- Dire che la tensione Seebeck nasce nel punto di saldatura.
- Confondere il coefficiente relativo di una NTC con una pendenza in Ω/°C.
- Attribuire il riconoscimento del materiale alla temperatura di regime, che a lungo andare è quella dell'oggetto per ogni materiale.

=== Domande introduttive e di comprensione

*Perché affiancare un TacTip a un sensore di forza e momento?* Il sensore dà il torsore, che da solo localizza il contatto solo se la superficie è nota; l'immagine dice quanto la superficie è cambiata. *E se il materiale rilassa?* La forza cala a geometria ferma: la misura ottica non se ne accorge come moto.

*Come funziona il voto di Hough?* Ogni pixel di bordo sostiene tutte le terne centro–raggio compatibili; i bordi reali concentrano i voti, il rumore li disperde.

*A che cosa serve il giunto freddo?* La coppia misura una differenza di temperatura: per avere quella assoluta occorre conoscere l'altra estremità.

=== Domande matematiche

*Ricavi l'uscita del ponte per una RTD.* Differenza di due partitori, denominatore comune, numeratore $R thin Delta R$; poi le approssimazioni, dicendo quale richiede $Delta R$ piccolo e quale $R$ grande.

*Che cosa succede alla densità se la membrana si espande uniformemente di un fattore $lambda$ nelle due direzioni?* I punti occupano un'area $lambda^2$ volte maggiore: la densità si divide per $lambda^2$; per $lambda=1+epsilon$ la variazione relativa è $-2 epsilon$, cioè meno la divergenza.

*Come calibrerebbe Steinhart–Hart?* Tre punti a temperature ben distanziate danno un sistema lineare 3 × 3; un quarto punto serve a verificare.

=== Domande applicative e di approfondimento

*Quale sensore per un polpastrello morbido che deve riconoscere materiali?* Serve risposta rapida, sensibilità e cedevolezza: una NTC piccola è sensibile e veloce; uno ionogel è cedevole ma lento e soggetto a deriva. Vanno confrontati tempo di assestamento, autoriscaldamento, sensibilità alla pressione.

*La pipeline segnala contatto senza che nulla tocchi: che cosa controlla?* Marcatori persi, immagine di riposo vecchia, illuminazione che altera la soglia, soglia troppo bassa.

*Domanda trasversale: che cosa hanno in comune ellissoide ottico e compensazione del giunto freddo?* In entrambi una grandezza che il modello assumeva costante viene misurata da un secondo sensore e inserita nella stima.

#ripasso

*Perché la compensazione del giunto freddo è additiva?* Perché l'integrale di Seebeck si spezza a una temperatura comune.

*Che cosa cambia fra regime e transitorio?* Il regime informa sulla temperatura, il transitorio sullo scambio termico e quindi sul materiale.

*Perché una taratura non si trasferisce fra codici?* Perché l'indice di deformazione dipende dalle sue scale di normalizzazione.
