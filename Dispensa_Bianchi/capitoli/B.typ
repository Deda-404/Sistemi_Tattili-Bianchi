#import "../stile.typ": *
#pagebreak(weak: true)
= Dalla deformazione al codice digitale <cap-B>

== Quanto cambia la resistenza di una griglia?
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 64-70 / loc. 1-7")

Per regolare una presa, o restituire all’operatore remoto una forza, occorre trasformare un carico in un segnale riproducibile. Si interpone un corpo elastico, si legge un piccolo spostamento e si risale alla forza. L’estensimetro (_strain gauge_) è una griglia solidale alla superficie, orientata lungo la deformazione da misurare.

A resistività $rho$ in Ω m costante, un conduttore di lunghezza $l_0$ e sezione $A_0$ ha $R_0=rho l_0/A_0$. Supponendo volume costante, $(l_0+Delta l)(A_0-Delta A)=l_0 A_0$. Eliminando la nuova sezione si trova
$ epsilon_a=Delta l/l_0, quad R/R_0=(1+epsilon_a)^2 approx 1+2epsilon_a, quad K=(Delta R/R_0)/epsilon_a . $ <estens>
Il fattore di estensimetro (_gauge factor_, GF, anche $lambda$) è adimensionale. Il valore 2 discende dal modello al primo ordine. Il valore di taratura va usato nel dispositivo reale. Con $L=5$ mm e allungamento di 5 µm si ha $epsilon_a=10^(-3)$, ossia 1000 µm/m. Con $K=2$ e 120 Ω la variazione è appena 0,24 Ω. La slide indica resistenze tipiche di 120–350 Ω.
== Quali variazioni si sommano nel ponte?
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 71-78 / loc. 8-15")

Si legga prima lo schema. Alimentazione $E_b$ positiva in alto, massa in basso, lettura $E_0$ positiva a destra. Chiamiamo $A$ il nodo centrale sinistro e $B$ quello destro.
#ill("ponte", 48%, [Ponte di Wheatstone e polarità della diagonale · 02-02, p. 71]) <fig-ponte>
Con voltmetro ideale la diagonale non assorbe corrente. Le correnti a sinistra e a destra sono $I_1=E_b/(R_1+R_4)$ e $I_2=E_b/(R_2+R_3)$. Partendo dal nodo alto, $V_A=E_b-R_1 I_1$ e $V_B=E_b-R_2 I_2$. Sottraendo,
$ E_0/E_b=(V_B-V_A)/E_b=R_1/(R_1+R_4)-R_2/(R_2+R_3)=(R_1 R_3-R_2 R_4)/((R_1+R_4)(R_2+R_3)). $ <ponte>
Il ponte è bilanciato per $R_1 R_3=R_2 R_4$. Quattro resistenze uguali bastano. Se aumenta solo $R_1$, $V_A$ diminuisce e l’uscita è positiva.

Partiamo dall’equilibrio e sostituiamo $R_1+Delta R_1$ in @ponte. Il numeratore residuo è $Delta R_1 R_3$. Posti $R_m=R_1+R_4$ e $alpha=R_3/(R_2+R_3)$, si ottiene
$ (Delta E_0)/E_b=alpha (Delta R_1/R_m)/(1+Delta R_1/R_m) = (Delta R_1/(4R))/(1+Delta R_1/(2R)) approx (Delta R_1)/(4R). $ <quarto>
La seconda uguaglianza vale a rami inizialmente uguali a $R$. L’ultimo passaggio richiede $abs(Delta R_1) << R$. Si possono ora sommare i contributi lineari, derivando i due partitori rispetto ai quattro rami. Con lo stesso $K$:
$ (Delta E_0)/E_b approx 1/4 sum_(i=1)^4 (-1)^(i+1) (Delta R_i)/R_i = K/4 (epsilon_1-epsilon_2+epsilon_3-epsilon_4). $ <somma>
Rami opposti hanno segno uguale. Per due attivi adiacenti (_half bridge_) resta $K(epsilon_1-epsilon_2)/4$. Deformazioni opposte raddoppiano il segnale del quarto di ponte. Quattro attivi (_full bridge_) alternati tra trazione e compressione lo quadruplicano. Un contributo comune ai quattro si annulla, anche esattamente se tutte le resistenze vengono moltiplicate per lo stesso fattore.
== Temperatura e resistenza dei cavi
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 79-92 / loc. 16-29")

Una variazione $Delta T$ modifica la resistività e dilata in modo diverso materiale e griglia. Indicando con $alpha_r$ il coefficiente resistivo e con $alpha_m,alpha_g$ quelli di dilatazione, tutti per grado, si sommano al primo ordine $Delta R_r=R_0 alpha_r Delta T$ e la risposta alla deformazione apparente $(alpha_m-alpha_g)Delta T$.
$ (Delta R_(Delta T))/R_0=Delta T (alpha_r+K(alpha_m-alpha_g)), quad epsilon_1-epsilon_2=(epsilon_"mecc"+epsilon_a)-epsilon_a . $ <termoponte>
Qui $epsilon_a$ designa la deformazione apparente. La seconda griglia deve seguire la stessa temperatura sullo stesso materiale senza sentire il carico. Un gradiente termico lascia un residuo.

Anche i fili di rame cambiano resistenza. Se un ramo comprende un gruppo $S$ di fili in serie, poniamo $r_S=sum_(i in S) R_(c i)$. Dividendo $Delta r_S=r_S beta_c Delta T$ per la resistenza del ramo e per $K$ si ricava l’errore equivalente.
$ epsilon_(a c S)=1/K r_S/(R_0+r_S) beta_c Delta T, quad E_"err" approx (V K)/4 (epsilon_(a c 1)-epsilon_(a c 2)+epsilon_(a c 3)-epsilon_(a c 4)). $ <fili>
Nella somma finale gli indici identificano i rami. Per esempio a otto fili i gruppi $S$ sono nell’ordine $(1,2)$, $(3,4)$, $(5,6)$ e $(7,8)$. Il primo coefficiente vale $(R_(c 1)+R_(c 2)) beta_c Delta T/(K(R_0+R_(c 1)+R_(c 2)))$. In questo gruppo di schemi la numerazione va letta localmente.
#table(columns:(1fr,2.4fr),[Collegamento],[Come si distribuisce la resistenza],
[Quarto, 2 fili],[Entrambi i fili nel ramo attivo. Si sommano e la deformazione apparente rimane.],
[Quarto, 3 fili],[Un filo per ramo adiacente. Il terzo è sulla diagonale ad alta impedenza.],
[Mezzo, 4 o 3 fili],[Due coppie uguali su rami adiacenti oppure due fili simmetrici e presa centrale quando le griglie sono vicine.],
[Intero, 8 o 4 fili],[Otto fili danno quattro coppie da combinare con segno alterno. Con ponte locale a quattro fili si portano fuori alimentazione e misura.])
La cancellazione richiede fili equivalenti alla stessa temperatura. La caduta sui fili di alimentazione può comunque modificare l’eccitazione effettiva. Collante e supporto devono isolare la griglia, evitando percorsi in parallelo. La p. 92 indica isolamento dell’ordine di migliaia di MΩ, incertezza aggiuntiva d’installazione circa ±1–3% e protezione dai campi mediante schermatura.
== Selezionare trazione o flessione con il cablaggio
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 93-113 / loc. 30-50")

In elasticità lineare monoassiale, la tensione normale $sigma$ in Pa è la forza su area. Il modulo di Young $E$ è la pendenza del tratto lineare. La contrazione laterale di un provino di diametro $D$ definisce il coefficiente di Poisson $nu$.
$ sigma=F/A=E epsilon_l, quad epsilon_l=Delta L/L, quad epsilon_t=Delta D/D=-nu epsilon_l . $ <assiale>
Siano $a=epsilon_N$, $b=epsilon_(M y)$ e $t$ la deriva comune. Per la coppia di facce simmetriche si leggono $a+b+t$ e $a-b+t$. Il contributo dell’altro momento si deve annullare scegliendo la posizione sulla sezione, altrimenti va incluso. Ruotando la griglia di 90° si ottiene $-nu(a plus.minus b)+t$. Sostituiamo in @somma e riportiamo il termine fra parentesi.
#table(columns:(2fr,1fr,1fr),[Montaggio],[Per trazione],[Per flessione],
[Una longitudinale],[$a+b+t$],[—],
[Con compensatrice],[$a+b$],[—],
[Longitudinale e trasversa sulla stessa faccia],[$(1+nu)(a+b)$],[—],
[Due longitudinali opposte, con due compensatrici per la somma o adiacenti per la differenza],[$2a$],[$2b$],
[Due longitudinali e due trasverse],[$2(1+nu)a$],[$2(1+nu)b$],
[Quattro longitudinali alternate per faccia],[—],[$4b$])
Per esempio per la flessione mista l’ordine è longitudinale sopra, longitudinale sotto, trasversa sotto, trasversa sopra. Il contributo assiale si cancella nella differenza di ciascuna coppia. Per la trazione si alternano invece gli orientamenti.

*Esercizio del tubo.* Per $D=26$ mm, $d=20,32$ mm, $E=205$ GPa, $nu=0,30$, $K=2,055$ e $R_0=120$ Ω si scelgono le due coppie miste per trazione. L’uscita di 10,0 mV con alimentazione di 10,0 V richiede
$ epsilon_l=2/(K(1+nu)) (Delta V_o)/V_i approx 748.6 dot 10^(-6), quad F=E epsilon_l pi/4 (D^2-d^2) approx 31 711 " N". $ <tubo>
La sezione anulare vale circa 206,6 mm². Il risultato usa la deformazione arrotondata della p. 113 e converte i millimetri quadrati in metri quadrati.
== Campionare senza caricare il ponte
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 114-117 / loc. 51-54   •   02-03_Force_Sensing_pp118-166.pdf · orig. 118-130 / loc. 1-13")

Il dispositivo di acquisizione (_data acquisition_, DAQ) condiziona il segnale prima della conversione. Un campionamento con periodo $T_s$ replica lo spettro a multipli di $omega_s=2pi/T_s$. Se la banda termina a $omega_M$, la separazione fra repliche richiede $omega_s>2omega_M$. La pulsazione di Nyquist è $omega_s/2$. Un disturbo già ripiegato in banda per _aliasing_ non si distingue dal segnale utile con il solo filtro digitale.

L’inseguitore di tensione (_voltage follower_) riporta l’uscita all’ingresso invertente. In regime lineare ideale $V_- = V_+$ e le correnti d’ingresso sono nulle. L’uscita segue l’ingresso e pilota il carico nei limiti di corrente. Vale la condizione di impedenza del capitolo precedente.
$ G_"inv"=-R_2/R_1, quad G_"non inv"=1+R_2/R_1, quad V_o=(V_1-V_2)R_4/R_3 . $ <opamp>
Nell’invertente la stessa corrente $V_i/R_1$ attraversa la retroazione verso l’uscita. Nel non invertente il nodo di retroazione vale $V_i=V_o R_1/(R_1+R_2)$. Nel differenziale della p. 124 si impongono $R_1=R_3$ e $R_2=R_4$, così un identico incremento sui due ingressi scompare.
#nota("Incongruenza")[Le pp. 125–128 portano il titolo “Inverting amplifier”. Segnale sul morsetto positivo, partitore in retroazione e risultato $1+R_2/R_1$ corrispondono al non invertente di p. 124.]

Nell’amplificatore da strumentazione (_instrumentation amplifier_) la differenza tra ingressi forza la corrente $(V^- - V^+)/R_G$ nel resistore comune. Le due cadute su $R_1$ si sommano. Lo stadio successivo sottrae nell’ordine opposto.
$ V_1-V_2=(1+2R_1/R_G)(V^- - V^+), quad V_o=R_3/R_2 (V_2-V_1). $ <ina>
== Dalla specifica di Butterworth al circuito
#fonte("02-03_Force_Sensing_pp118-166.pdf · orig. 131-138 / loc. 14-21")

Un passa-basso deve lasciare la banda di misura e attenuare prima delle repliche. Per ordine $n$ e pulsazione di taglio $omega_f$ la risposta di Butterworth è massimamente piatta in banda passante.
$ abs(F_a(j omega))=1/sqrt(1+(omega/omega_f)^(2n)), quad s_k=omega_f e^(j pi (n+1+2k)/(2n)). $ <butter>
#nota("Modulo o modulo al quadrato?")[A p. 131 compare $abs(F_B(j omega))=1/(1+(omega/omega_f)^(2n))$. A p. 132 il membro destro corrisponde a $F_a(j omega) F_a(-j omega)$, cioè al modulo *quadrato* per coefficienti reali. Con $n=2$ la p. 134 esplicita la radice e il valore al taglio. In @butter si è seguito questo secondo significato per il modulo.]
A taglio il modulo vale $1/sqrt(2)$. Il prodotto $F_a(s) F_a(-s)$ ha denominatore $1+(s/(j omega_f))^(2n)$. Imponendo la potenza uguale a $-1=e^(j pi(1+2k))$ si ottengono le $2n$ radici con $k=0,...,2n-1$. Si prendono quelle a parte reale negativa. Aumentare $n$ rende più ripida la transizione, con maggiore rotazione di fase e sovraelongazione nelle risposte illustrate a p. 133.

Per ritrovare i denominatori senza ricalcolare ogni radice, si usa la variabile normalizzata $s'=s/omega_f$ e si legge la riga dell’ordine scelto. La colonna $alpha_i$ moltiplica $(s')^i$.
#ill("polinomi", 73%, [Coefficienti del denominatore di Butterworth dagli ordini 1 a 8 · 02-03, p. 131]) <fig-polinomi>
Per esempio, per l’ordine quattro si ottiene $(s')^4+2.613(s')^3+3.414(s')^2+2.613s'+1$. Lo stesso polinomio, a meno degli arrotondamenti, si ottiene moltiplicando le due sezioni della catena di acquisizione. La p. 131 propone idealmente un taglio a metà fra banda utile e Nyquist. L’esempio di p. 157 richiede che sia compreso fra le due, senza imporre la media aritmetica.

Si osservino i due nodi del circuito. Il morsetto invertente è a massa virtuale e il condensatore di retroazione è $C_2$.
#ill("butter", 62%, [Sezione attiva invertente · 02-03, p. 134]) <fig-butter>
Al morsetto invertente $v_x/R+s C_2 V_o=0$. Al nodo $v_x$ le tre correnti resistive uscenti e quella capacitiva danno $(3+s R C_1)v_x=V_i+V_o$. Sostituendo e dividendo per il coefficiente quadratico,
$ V_o/V_i=(-1)/(1+3s R C_2+s^2 R^2 C_1 C_2)=(-omega_f^2)/(s^2+2xi omega_f s+omega_f^2). $ <sezione>
Scelto $omega_f=1/(R C)$ si impongono $C_1 C_2=C^2$ e $3 C_2=2xi C$. Quindi $C_1=3C/(2xi)$, $C_2=2xi C/3$, $Q=1/(2xi)$. Il numeratore positivo della funzione obiettivo a p. 134 descrive il passa-basso a guadagno statico unitario. Il circuito riportato ne inverte la polarità.  Per il secondo ordine Butterworth $xi=Q=1/sqrt(2) approx 0,7071$ e si trovano $2,121C$ e $0,4714C$.
== Una catena per segnali di pochi millivolt
#fonte("02-03_Force_Sensing_pp118-166.pdf · orig. 139-158 / loc. 22-41")

Seguiamo il percorso in alto e poi la linea di riferimento comune in basso.
#ill("catena", 98%, [Acquisizione del ponte fino al controllore · 02-03, p. 140]) <fig-catena>
La sensibilità è $S_B=1000 V_("out,FS")/V_"exc"$ in mV/V. Con 2 mV/V e 5 V si hanno ±10 mV agli estremi. La p. 149 usa il nodo sinistro come positivo e scambia i numeri inferiori rispetto a p. 71. Occorre riferire il segno a VBR+ e VBR−.

Il circuito riporta REF5050 (titolo “REF 550”) alimentato a 7–12 V e inseguitore OPA197 per erogare corrente senza caricare il riferimento. Lavorare esattamente sul limite positivo di alimentazione del buffer è problematico. Ai due lati del riferimento compaiono 1 e 10 µF. Il disaccoppiamento offre una via a bassa impedenza ai disturbi veloci. Con $Z_C=1/(j 2pi f C)$ e 1 µF si passa da circa 159 Ω a 1 kHz a 1,59 Ω a 100 kHz. Nella misura raziometrica il codice dipende da $V_"in"/V_"ref"$. Se il primo è proporzionale all’eccitazione e questa coincide con il riferimento, la variazione comune lenta si semplifica.

Due resistenze uguali da 100 Ω e due capacità a massa $C_"CM"=1$ nF preservano la simmetria. Fra i fili è posto $C_D=10$ nF. Per modo differenziale le capacità verso massa sono in serie, per modo comune il condensatore trasversale non vede tensione.
$ f_D=1/(2pi R(2C_D+C_"CM")) approx 75.8 " kHz", quad f_"CM"=1/(2pi R C_"CM") approx 1.59 " MHz". $ <emi>
Questi tagli sopprimono interferenze ad alta frequenza. La banda utile arriva a 50 Hz. L’INA333 usa $2R_1=100$ kΩ, $R_G=1,15$ kΩ, secondo stadio unitario. Da @ina si ha circa $2,5 " V"+88 V_"diff"$, dunque un’escursione di ±0,88 V intorno al riferimento.

Il filtro antiripiegamento (_anti-aliasing_) ha taglio a 100 Hz, tra 50 Hz e Nyquist a 1000 Hz. Per $n=4$ gli angoli iniziano da $5pi/8$ con passo $pi/4$. Le coppie coniugate stabili danno fattori normalizzati $s^2+0,7654s+1$ e $s^2+1,8478s+1$, con variabile normalizzata alla pulsazione di taglio. Le sezioni hanno $(Q,xi)$ pari a $(0.5412,0.9239)$ e $(1.3065,0.3827)$. Le due inversioni di @sezione si compensano.
== Quali bit rappresentano la forza?
#fonte("02-03_Force_Sensing_pp118-166.pdf · orig. 159-166 / loc. 42-49")

La rete differenziale all’ingresso dell’ADS1220 ha rami da 1 kΩ, capacità a massa da 10 nF e trasversale da 10–47 nF nello schema dettagliato. Il convertitore analogico-digitale (ADC) legge AIN0 meno AIN1, sottraendo i 2,5 V. Il guadagno programmabile è 1. Il modulatore delta-sigma sovracampiona, il filtro digitale attenua il rumore fuori banda e il decimatore riduce la frequenza dei dati. Per frequenza interna $f_S$ e frequenza dei dati $f_D$, il rapporto di decimazione è $f_S/f_D$. A parità di potenza di rumore e nell’ipotesi di spettro piatto della p. 164, distribuire il rumore su una banda $K$ volte più ampia ne lascia una frazione $1/K$ nella banda iniziale dopo filtraggio ideale. La p. 162 indica invece rumore sagomato per il modulatore reale e non richiede un mantenitore esterno. Ogni codice in complemento a due rappresenta una media filtrata sull’intervallo di conversione.

Per $N$ bit il passo ideale (_least significant bit_, LSB) su intervallo bipolare e il rapporto segnale-rumore ideale in dB delle slide sono
$ "LSB"=(2V_"ref")/2^N, quad "SNR"_"ADC"=6.02N+1.76, quad T_"dato"=1/f_"dato". $ <adc>
Con 24 bit si hanno 16 777 216 livelli e 10 V divisi per quel numero danno 0,596 µV. Il requisito è superare la gamma dinamica del sensore in dB. La p. 165 indica fino a 20 bit effettivi in condizioni favorevoli. A 2000 campioni/s il periodo è 500 µs, con risultato successivo assestato dopo un ciclo anche al cambio di configurazione indicato a p. 166. Il rumore reale dipende anche da riferimento, amplificazione e frequenza dei dati. Resta da capire come separare più carichi che agiscono contemporaneamente sullo stesso corpo.
#ripasso

*Come controllare il segno alla lavagna?* Aumentare solo la resistenza superiore sinistra. La tensione del nodo sinistro scende e la differenza destra meno sinistra sale.

*Perché un amplificatore differenziale può leggere un disturbo comune?* Se i rapporti dei resistori differiscono, le due copie del disturbo arrivano con pesi diversi. La sottrazione lascia un residuo.

*Si può correggere digitalmente un alias?* Una volta che due componenti diverse producono gli stessi campioni non si può separarle da quei soli dati. Occorre limitare lo spettro prima del campionamento.
