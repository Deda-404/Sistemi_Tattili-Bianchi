#import "../stile.typ": *
#pagebreak(weak: true)
= Dalla deformazione al codice digitale <cap-B>

== Quanto cambia la resistenza di una griglia?
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 64–70 / loc. 1–7")

Una mano robotica trattiene una penna. Se la presa è troppo debole, la penna scorre. Un serraggio eccessivo può deformare il corpo della penna e rende difficile riposizionarla. L'esempio della Shadow Dextrous Hand a p. 66 riporta al problema della percezione per l'azione. La forza deve essere osservata nel percorso del carico che si vuole regolare, tenendo presente la cancellazione di @serraggio.

Nell'esplorazione bilaterale di p. 67 l'operatore muove il dispositivo locale (_master_) e il robot remoto (_slave_) interagisce con l'ambiente. Il comando attraversa la barriera fra i due siti. Accanto a immagini e suoni torna informazione meccanica per la restituzione aptica. Un errore di zero nella misura di forza può far percepire un contatto inesistente. Un ritardo può far percepire la reazione quando il movimento è già cambiato. Nel @cap-G studieremo l'anello completo. Qui seguiamo il ramo che dal carico remoto arriva al dato digitale.

=== Dalla forza alla variazione di lunghezza

Interponiamo un elemento elastico che si deformi in modo riproducibile sotto carico. Definiamo una lunghezza di riferimento $L$ lungo la direzione di misura. La deformazione longitudinale media è $epsilon_a=(Delta L)/L$, positiva in trazione. È adimensionale e si può esprimere in micrometri per metro. Per esempio $1 " µm/m"=10^(-6)$. La stessa variazione assoluta di lunghezza indica una deformazione maggiore se misurata su una base più corta.

Per passare dalla deformazione alla forza occorre una seconda relazione. Nel caso elementare di un tratto prismatico di sezione $A_s$, in trazione centrata e in regime elastico lineare, la tensione meccanica è $F/A_s$ e il modulo di Young $E$ la lega alla deformazione. Pertanto $epsilon_a=F/(E A_s)$. Se il carico è flettente si possono avere facce tese e compresse. Una coppia applicata a una struttura opportunamente sagomata può essere misurata allo stesso modo, una volta nota la relazione fra momento e deformazioni locali. La forza si misura così indirettamente attraverso piccoli spostamenti.

L'*estensimetro* (_strain gauge_) trasforma questa variazione geometrica in una variazione di resistenza. Seguiamo la pista della @fig-griglia da una piazzola all'altra. I tratti rettilinei sono affiancati ma connessi elettricamente in serie dalle inversioni alle estremità.

#ill("griglia", 23%, [Griglia, piazzole rivestite in rame, supporto e incapsulamento. Fonte 02-02, p. 69, serie CEA.]) <fig-griglia>

La serpentina permette di alloggiare una pista lunga entro una base di misura corta. La maggior parte del percorso è orientata lungo l'asse sensibile. Quando la superficie si allunga, anche due tratti percorsi dalla corrente in versi opposti si allungano. Le loro resistenze aumentano entrambe. Il supporto e l'adesivo trasferiscono alla griglia la deformazione del pezzo e devono isolarla elettricamente. Un incollaggio imperfetto può trasmettere soltanto una frazione della deformazione. Per questo la taratura della griglia e quella dell'intero trasduttore hanno scopi diversi.

Indichiamo con $l_0$ la lunghezza iniziale del conduttore lungo la pista e con $A_0$ la sua sezione trasversale. Sono grandezze diverse dalla base $L$ e dall'area resistente $A_s$ del pezzo. Se la deformazione è uniforme e trasmessa integralmente, trascurando le curve terminali, $(Delta l)/l_0=(Delta L)/L$. In presenza di un forte gradiente di deformazione una griglia estesa risponde a una media sui tratti sensibili. Ridurre la base consente di avvicinarsi alla misura locale, ma cambia la geometria disponibile per la pista.

=== Geometria e resistività

Per un filo omogeneo di resistività $rho_0$ in Ω m, lunghezza in m e sezione in m², $R_0=rho_0 l_0/A_0$ è in ohm. In trazione il filo si allunga e la sezione si riduce. Entrambi gli effetti aumentano la resistenza. La resistività può a sua volta variare. Per distinguere i tre contributi usiamo dapprima un incremento *con segno* $delta A=A-A_0$.

*Ricostruzione dalla legge di p. 69.* Dividiamo il valore dopo la deformazione per quello iniziale. Si ottiene un prodotto di rapporti adimensionali. Sviluppando $1/(1+x)=1-x+O(x^2)$ e trascurando i prodotti di incrementi relativi piccoli si ricava
$ R/R_0=(1+(Delta rho)/rho_0)(1+(Delta l)/l_0)/(1+(delta A)/A_0),
 quad (Delta R)/R_0 approx (Delta rho)/rho_0 + (Delta l)/l_0 - (delta A)/A_0 . $ <resistivita>
Il primo termine descrive la risposta del materiale. Gli ultimi due sono geometrici. Una variazione di temperatura può modificare tutti e tre. Per isolare la risposta meccanica lavoriamo per ora a temperatura costante.

*Modello della fonte.* A p. 69 $Delta A$ è invece la riduzione positiva in trazione, quindi $delta A=-Delta A$. Si impongono resistività invariata e volume costante del conduttore. L'uguaglianza $V=A_0 l_0=(l_0+Delta l)(A_0-Delta A)$ implica $A_0-Delta A=A_0 l_0/(l_0+Delta l)$. Sostituiamo la nuova sezione prima di linearizzare.
$ R=rho_0 (l_0+Delta l)/(A_0-Delta A)=rho_0 (l_0+Delta l)^2/(A_0 l_0)
 = R_0(1+epsilon_a)^2 . $ <volume>
Sottraiamo $R_0$ e dividiamo per $R_0$. Il termine lineare compare due volte, una per la lunghezza e una per l'inverso della sezione. Per $abs(epsilon_a) << 1$ resta
$ (Delta R)/R_0=2 epsilon_a+epsilon_a^2 approx 2 epsilon_a,
 quad K=((Delta R)/R_0)/epsilon_a, quad Delta R approx K R_0 epsilon_a . $ <estens>

Il *fattore di estensimetro* (_gauge factor_, GF) è la variazione relativa di resistenza per unità di deformazione. Le lettere $lambda$ e $K$ del riquadro di p. 69 indicano la stessa grandezza. La barra fra i simboli separa due notazioni. Nel rapporto si usano i valori di riferimento, qui esplicitati con il pedice zero. Per deformazione finita diversa da zero il modello a volume costante dà il fattore secante $2+epsilon_a$. Il limite per deformazione nulla, ossia la pendenza all'origine, vale 2. La scrittura $Delta R=2 R_0 (Delta l)/l_0$ della slide è dunque al primo ordine. Il valore da usare per la misura è quello di taratura della griglia.

=== Quale ipotesi cambia usando il coefficiente di Poisson?

*Approfondimento matematico.* Consideriamo un filo isotropo libero di contrarsi trasversalmente in trazione monoassiale. Se le due dimensioni trasverse hanno la stessa deformazione $-nu epsilon_a$, l'area si moltiplica per $(1-nu epsilon_a)^2$. Quindi $(delta A)/A_0 approx -2 nu epsilon_a$. Inserendo questo risultato in @resistivita e dividendo per la deformazione,
$ K approx 1+2 nu + ((Delta rho)/rho_0)/epsilon_a . $ <poisson-gf>
L'ultimo termine rappresenta la componente piezoresistiva a temperatura costante. Il rapporto va inteso nel limite di piccole deformazioni se si cerca la sensibilità iniziale. Non si può attribuire l'intera risposta di una griglia reale alla sola geometria.

Il volume relativo diventa $(1+epsilon_a)(1-nu epsilon_a)^2 approx 1+(1-2 nu)epsilon_a$. Per $nu=1/2$ si conserva il volume al primo ordine. A resistività invariata si ritrova $K approx 2$. Per $nu="0,30"$ la sola parte geometrica varrebbe invece 1,60. Questo confronto chiarisce perché sommare un altro termine di Poisson al 2 di @estens conterebbe due volte l'effetto trasversale. Inoltre il coefficiente del filo libero e quello del pezzo che vincola la griglia incollata non sono intercambiabili.

=== Quanto è grande il segnale?

Nella @fig-gf l'ascissa rappresenta la deformazione e l'ordinata la variazione relativa di resistenza. Le tacche vanno lette con le scale indicate. Il calcolo a fianco del grafico consente di controllare l'ordine di grandezza senza misurare l'inclinazione sulla pagina.

#ill("gf", 81%, [Retta di sensibilità e verifica per una griglia da 120 Ω. Fonte 02-02, p. 70.]) <fig-gf>

La base di 5 mm si allunga di 5 µm. In metri il rapporto è $(5 dot 10^(-6))/(5 dot 10^(-3))=10^(-3)$, ossia 1000 µm/m. Il passaggio da una divisione orizzontale a due verticali corrisponde a $K approx 2$. La relazione $alpha=arctan K$ per l'angolo del grafico presuppone che le scale grafiche siano coerenti sui due assi. Ridimensionando l'immagine in una sola direzione cambierebbe l'angolo visivo, mentre il rapporto fisico resterebbe invariato.

Per $R_0=120$ Ω, al limite inferiore dell'intervallo tipico 120–350 Ω riportato, la variazione relativa è $2 dot 10^(-3)$ e quella assoluta $120 dot 2 dot 10^(-3)="0,24"$ Ω. La resistenza finale vale 120,24 Ω. Il termine quadratico di @estens aggiungerebbe appena $120 dot 10^(-6)$ Ω nel modello ideale. Rispetto alla variazione lineare sono 0,05%. Questa stima riguarda soltanto l'approssimazione geometrica.

Ci interessa distinguere due decimi di punto percentuale su una grande componente costante. Possiamo costruire due tensioni uguali a riposo e misurarne la differenza sotto carico. In questo modo lo zero del segnale coincide con l'equilibrio del circuito e si può amplificare direttamente il piccolo sbilanciamento.

== Quali variazioni si sommano nel ponte?
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 71–78 / loc. 8–15")

Il ponte di Wheatstone confronta due partitori alimentati dalla stessa sorgente. Prima di scrivere la tensione di uscita occorre fissare i versi. Nella @fig-ponte l'alimentazione $E_b$ è positiva in alto e la diagonale di misura è positiva a destra. Nella @fig-nodi il nodo superiore si chiama $C$, quello inferiore $G$ ed è posto a massa. I punti intermedi sono $A$ a sinistra e $B$ a destra.

#grid(columns:(1fr,1fr),gutter:10pt,
  align(horizon)[#ill("ponte", 98%, [Polarità della diagonale. Fonte 02-02, p. 71.]) <fig-ponte>],
  align(horizon)[#ill("nodi", 81%, [Nodi e correnti nei due rami. Fonte 02-02, p. 72.]) <fig-nodi>])

Il simbolo centrale rappresenta la lettura della tensione. Il calcolo delle pp. 71–72 assume una misura a vuoto. Con impedenza d'ingresso idealmente infinita nessuna corrente attraversa la diagonale. Nei due percorsi da $C$ a $G$ circolano allora $I_1$ attraverso $R_1,R_4$ e $I_2$ attraverso $R_2,R_3$. Tutte le resistenze sono positive. La legge di maglia dà
$ E_b=(R_1+R_4)I_1=(R_2+R_3)I_2, quad I_2/I_1=(R_1+R_4)/(R_2+R_3) . $ <maglie>

Sottraendo dal potenziale del nodo $C$ la caduta su ciascun resistore superiore otteniamo $V_A=E_b-R_1 I_1$ e $V_B=E_b-R_2 I_2$. Sottraendo nell'ordine fissato dalla diagonale si trova $E_0=V_B-V_A=R_1 I_1-R_2 I_2$. È la prima maglia di p. 72 scritta come $-E_0-R_2 I_2+R_1 I_1=0$. Per $E_b!=0$ dividiamo per l'eccitazione e usiamo @maglie. Portando a denominatore comune i due termini $R_1 R_2$ si cancellano.
$ E_0/E_b=R_1/(R_1+R_4)-R_2/(R_2+R_3)
 =(R_1 R_3-R_2 R_4)/((R_1+R_4)(R_2+R_3)) . $ <ponte>

Una verifica indipendente parte dalla massa. Il nodo destro vale $R_3 I_2$, il sinistro $R_4 I_1$. La loro differenza dà lo stesso risultato. Se aumenta solo $R_1$, $I_1$ diminuisce e con essa diminuisce $V_A=R_4 I_1$. L'uscita deve quindi crescere. Scambiando gli ingressi dell'amplificatore si invertirebbero tutti i segni successivi.

Il ponte è bilanciato per $R_1 R_3=R_2 R_4$, cioè $R_1/R_2=R_4/R_3$. Quattro resistenze identiche sono una soluzione particolare. Anche con uscita nulla circola corrente. Per quattro resistenze uguali a $R$ le due tensioni intermedie sono $E_b/2$. L'amplificatore dovrà leggere una differenza piccola fra due potenziali che possono essere grandi rispetto a essa.

=== Quarto di ponte senza linearizzare

Sia attiva la sola griglia $R_1$. Partiamo dal bilanciamento e sostituiamo $R_1+Delta R_1$ nella @ponte. Il numeratore diventa $(R_1+Delta R_1)R_3-R_2 R_4=Delta R_1 R_3$. Al denominatore il primo fattore diventa $R_1+R_4+Delta R_1$. Poiché il valore iniziale dell'uscita è nullo, la nuova uscita coincide con $Delta E_0$. Poniamo come a p. 74 $R_m=R_1+R_4$ in ohm e $alpha=R_3/(R_2+R_3)$ adimensionale.

Raccogliendo $R_m$ dal primo fattore si ottengono in sequenza
$ (Delta E_0)/E_b=(Delta R_1 R_3)/((R_m+Delta R_1)(R_2+R_3))
 =alpha ((Delta R_1)/R_m)/(1+(Delta R_1)/R_m) . $ <unramo>
Con quattro resistenze nominali uguali $alpha=1/2$ e $R_m=2R$. Definiamo $x=(Delta R_1)/R$ ed $eta=(Delta E_0)/E_b$. La relazione esatta e i primi termini per $abs(x) << 1$ sono
$ eta=x/(4+2x)=x/4 1/(1+x/2)=x/4-x^2/8+O(x^3) approx K epsilon_1/4 . $ <quarto>
Il segnale normalizzato è adimensionale, spesso espresso in mV/V. Nella legge finale si sono compiute due linearizzazioni distinte. La prima riguarda il ponte, la seconda il trasduttore che lega $x$ a $epsilon_1$. All'origine la sensibilità in V per unità di deformazione vale $E_b K/4$.

*Controllo dell'approssimazione.* Con $x!=0$ l'errore relativo del modello $eta_"lin"=x/4$ rispetto all'uscita esatta si calcola senza espansioni. Dividendo $eta_"lin"$ per $eta$ rimane $1+x/2$. Lo scarto relativo con segno è $x/2$. In trazione con $K>0$ la retta sovrastima l'uscita. Per ricavare la deformazione da un segnale più grande possiamo invertire il circuito prima di applicare la legge della griglia. Moltiplicando per $4+2x$ e raccogliendo $x$,
$ 4 eta=x(1-2 eta), quad x=(4 eta)/(1-2 eta), quad epsilon_1=(4 eta)/(K(1-2 eta)) . $ <invquarto>
L'ultima uguaglianza assume $x=K epsilon_1$ con $K$ costante e diverso da zero. Per $R_1+Delta R_1>0$ vale $x> -1$ e l'uscita del quarto simmetrico rimane fra $-1/2$ e $1/2$. Il limite superiore corrisponde a un ramo che tende al circuito aperto. L'inversa diventa estremamente sensibile prima di raggiungerlo.

=== Che cosa significa sovrapporre le variazioni?

Il circuito è lineare rispetto all'eccitazione per resistenze fissate. La dipendenza dai valori resistivi è invece razionale. La sovrapposizione delle variazioni di p. 76 si giustifica differenziando @ponte nel punto di lavoro. Per il primo partitore la variazione del numeratore dà $(Delta R_1)/(R_1+R_4)$, quella del denominatore dà $-(R_1(Delta R_1+Delta R_4))/(R_1+R_4)^2$. Sommando resta $(R_4 Delta R_1-R_1 Delta R_4)/(R_1+R_4)^2$. Il secondo partitore va sottratto.

*Ricostruzione per rapporti generici.* Poniamo $x_i=(Delta R_i)/R_i$ e definiamo $a=R_1/(R_1+R_4)$, $b=R_2/(R_2+R_3)$. Raccogliendo i prodotti dei valori nominali si trova
$ (Delta E_0)/E_b approx a(1-a)(x_1-x_4)-b(1-b)(x_2-x_3) . $ <pesi-ponte>
All'equilibrio $a=b$. Il fattore comune $a(1-a)=1/4-(a-1/2)^2$ è massimo per $a=1/2$. Il bilanciamento da solo non garantisce quindi il fattore $1/4$. Se ogni resistenza superiore è doppia della corrispondente inferiore, per esempio, il ponte è bilanciato e il fattore vale $2/9$.

Con partitori simmetrici, piccoli incrementi e lo stesso $K$ per tutte le griglie attive si recupera la seconda legge fondamentale delle misure estensimetriche di p. 76,
$ (Delta E_0)/E_b approx 1/4 sum_(i=1)^4 (-1)^(i+1) (Delta R_i)/R_i
 = K/4 (epsilon_1-epsilon_2+epsilon_3-epsilon_4) . $ <somma>
Gli indici dispari hanno segno positivo, i pari negativo. Due rami adiacenti sottraggono le variazioni relative. Due rami opposti le sommano. Due griglie adiacenti che sentono deformazioni meccaniche opposte producono quindi contributi elettrici concordi. Una variazione relativa uguale su tutti i rami si cancella. Quest'ultima proprietà è esatta anche per variazioni finite, perché un fattore comune si semplifica in ciascun partitore di @ponte.

=== Configurazioni e segni locali

Nella @fig-ponti le frecce indicano i rami attivi. Per leggere le espressioni sotto gli schemi occorre identificare di nuovo i resistori. Il disegno ora procede dall'alto verso il basso prima a sinistra, poi dal basso verso l'alto a destra.

#ill("ponti", 76%, [Quarto con ramo positivo o negativo, mezzo e ponte intero. Fonte 02-02, p. 77, ripresa a p. 78.]) <fig-ponti>

#nota("Cambio di numerazione")[
Alle pp. 71–76 il resistore inferiore sinistro è $R_4$ e il superiore destro è $R_2$. Alle pp. 77–78 sono scambiati. Entrambi compaiono con segno negativo in @somma. La formula al primo ordine resta quindi uguale, ma per il calcolo esatto cambiano gli abbinamenti nei denominatori.
]

Usiamo da qui alla fine della sezione la numerazione della @fig-ponti. A riposo ogni resistenza vale $R$, dopo il carico vale $R(1+x_i)$. A sinistra la caduta normalizzata sul ramo alto è $(1+x_1)/(2+x_1+x_2)$ e a destra è $(1+x_4)/(2+x_4+x_3)$. Per evidenziare lo scostamento dall'equilibrio sottraiamo $1/2$ da ciascun rapporto. Resta esattamente
$ eta=(x_1-x_2)/(2(2+x_1+x_2))+(x_3-x_4)/(2(2+x_3+x_4)) . $ <quattro>

Con il solo $x_2=x$ attivo si ottiene $-x/(4+2x)$, di segno opposto al quarto con sola $R_1$. Con due griglie attive a sinistra basta il primo termine. Se $x_1=x$ e $x_2=-x$, la somma al denominatore si annulla e si trova $eta=x/2$. Se anche $x_3=x$ e $x_4=-x$, i due termini sono uguali e si trova $eta=x$. Queste due ultime relazioni sono esatte rispetto a $x$ perché la resistenza complessiva di ogni partitore resta costante. Richiedono $abs(x)<1$ per la positività delle resistenze. La linearità rispetto alla forza richiede ulteriormente una risposta lineare dell'elemento elastico e delle griglie.

Se invece una griglia longitudinale e una trasversale sentono $x_1=x$ e $x_2=-nu x$, il mezzo ponte dà $eta=(1+nu)x/(2(2+(1-nu)x))$. Solo al primo ordine rimane $(1+nu)x/4$. Contare le griglie attive senza specificarne orientazione e cablaggio non determina la sensibilità.

*Esempio costruito sui dati di p. 70.* Alimentiamo il ponte a 5 V e assumiamo $K=2$, deformazione di modulo $10^(-3)$ e resistenze da 120 Ω. La variazione di modulo 0,24 Ω dà $x="0,002"$. Applichiamo @quattro nelle tre configurazioni della @tab-ponti, usando variazioni opposte di uguale modulo dove indicate.

#figure(table(columns:(1.25fr,1.55fr,1fr,1fr),
  table.header([Configurazione],[$(x_1,x_2,x_3,x_4)$],[Uscita esatta],[Primo ordine]),
  [Quarto],[$(x,0,0,0)$],[2,4975 mV],[2,5000 mV],
  [Mezzo],[$(x,-x,0,0)$],[5,0000 mV],[5,0000 mV],
  [Intero],[$(x,-x,x,-x)$],[10,0000 mV],[10,0000 mV]),
  caption:[Uscite calcolate a 5 V. I valori esatti rispetto al modello resistivo sono arrotondati a quattro decimali.]) <tab-ponti>

Per il quarto la sostituzione diretta dà $5 dot "0,002"/"4,004"$ V. Lo scarto rispetto alla retta è circa 2,50 µV, cioè lo 0,1% del valore esatto. Per il mezzo le due variazioni cambiano la divisione di tensione senza cambiare la corrente totale del ramo. Il ponte intero fa muovere i due nodi in versi opposti e raddoppia ancora la differenza. Per scegliere la configurazione reale serve ora distinguere le deformazioni che cambiano segno da quelle che interessano tutti i rami nello stesso verso. La p. 78 segnala in particolare che la temperatura può produrre variazioni resistive comparabili a quelle meccaniche.

== Temperatura e resistenza dei cavi
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 79–92 / loc. 16–29")

=== Perché il ponte può indicare una forza a vuoto?

Immaginiamo di azzerare una pinza a freddo e di lasciarla aperta mentre si riscalda il motore. Se la resistenza della griglia aumenta, il quarto di ponte fornisce un segnale positivo anche senza contatto. Per interpretarlo occorre distinguere ciò che accade nel materiale resistivo, nel vincolo fra griglia e pezzo e nei fili che raggiungono l'elettronica.

Fissiamo una temperatura di riferimento $T_0$ alla quale la griglia ha resistenza $R_0$. Poniamo $Delta T=T-T_0$. Gli incrementi hanno lo stesso valore numerico in kelvin e in gradi Celsius. Usiamo coefficienti in $ "K"^(-1)$ costanti nell'intervallo in esame. La lettera $K$ in corsivo indica invece il fattore adimensionale della griglia.

*Resistività.* La p. 79 chiama $alpha_p$ il coefficiente termico della resistività. Nell'intorno del riferimento $rho(T)-rho_0 approx rho_0 alpha_p Delta T$. Per isolare questo effetto teniamo fissa la geometria. Moltiplicando entrambi i membri per $l_0/A_0$ e usando $R_0=rho_0 l_0/A_0$ otteniamo $Delta R_rho approx R_0 alpha_p Delta T$.

*Dilatazione differenziale.* Su una base iniziale $l$ il materiale del pezzo si allungherebbe liberamente di $l alpha_m Delta T$. Una griglia libera si allungherebbe di $l alpha_g Delta T$. Se l'adesione è perfetta e il pezzo impone la sua dilatazione alla griglia, quest'ultima deve recuperare la differenza $l(alpha_m-alpha_g)Delta T$. Dividendo per $l$ si trova la deformazione imposta rispetto alla dilatazione libera della griglia. Per @estens il secondo contributo resistivo è quindi $R_0 K(alpha_m-alpha_g)Delta T$. Il suo segno si inverte scambiando l'ordine dei coefficienti.

Nell'approssimazione delle pp. 79–80 si trascurano prodotti di incrementi, variazioni di $K$ ed effetti ulteriori di vincolo. Sommiamo i due contributi. Dividendo ancora per $K!=0$ si trova la deformazione meccanica che produrrebbe la medesima lettura, detta *deformazione apparente*.
$ (Delta R_(Delta T))/R_0 approx (alpha_p+K(alpha_m-alpha_g))Delta T,
 quad t=(Delta R_(Delta T))/(K R_0) approx (alpha_p/K+alpha_m-alpha_g)Delta T . $ <termoponte>

Anche con dilatazioni uguali resta il contributo di resistività. Viceversa una deriva totale nulla può derivare dalla cancellazione di due termini non nulli. Il modello descrive i due effetti separati nella lezione. Se si dispone già della curva di risposta a vuoto della griglia incollata su quel materiale, sommarvi nuovamente entrambi i contributi può contare due volte la stessa deriva. Un pezzo trattenuto agli estremi può inoltre sviluppare tensioni meccaniche reali al riscaldamento. La prova a vuoto deve riprodurre i vincoli dell'applicazione.

=== Una seconda griglia come riferimento

Nella @fig-compensa seguiamo il percorso delle forze. Le frecce tirano il pezzo forato, mentre il tassello separato è scarico. Nella @fig-mezzo seguiamo invece la corrente. Le griglie occupano i due rami superiori che hanno un estremo in comune. Si torna qui alla numerazione di p. 71.

#grid(columns:(1.3fr,1fr),gutter:10pt,
 align(horizon)[#ill("compensa", 100%, [Griglia attiva e provino scarico. Fonte 02-02, p. 81.]) <fig-compensa>],
 align(horizon)[#ill("mezzo", 87%, [Rami adiacenti 1 e 2. Fonte 02-02, p. 82.]) <fig-mezzo>])

A p. 82 il pedice $1a$ identifica il contributo del carico sulla prima griglia. Chiamiamolo $epsilon_"m"$. Scriviamo $t_1,t_2$ per le due deformazioni apparenti di @termoponte. Con griglie uguali e resistori di completamento stabili, nella @somma entrano $x_1=K(epsilon_"m"+t_1)$, $x_2=K t_2$ e $x_3=x_4=0$. Ne segue
$ (Delta E_0)/E_b approx K/4 (epsilon_"m"+t_1-t_2) approx K/4 epsilon_"m" quad "se" quad t_1=t_2 . $ <compensazione>

La compensatrice deve essere sullo stesso materiale, con la stessa risposta termica, alla stessa temperatura e fuori dal percorso del carico. Il segnale utile rimane quello di un quarto di ponte. Una seconda griglia in compressione raddoppierebbe la sensibilità soltanto se la sua deformazione meccanica fosse opposta a quella della prima. Una seconda griglia tesa allo stesso modo cancellerebbe anche la forza.

*Esempio costruito.* Con $alpha_p=20 dot 10^(-6) " K"^(-1)$, $alpha_m-alpha_g=5 dot 10^(-6) " K"^(-1)$ e $K=2$ si ottengono 15 µm/m per kelvin. Aumenti rispettivamente di 10 e 8 K producono 150 e 120 µm/m apparenti. Rimangono 30 µm/m a carico nullo, pari a $5 dot (2/4) dot 30 dot 10^(-6)$ V, ossia 75 µV a 5 V. Un gradiente vicino al motore può perciò essere importante anche a regime. Durante il riscaldamento contano anche le diverse velocità con cui tassello e pezzo raggiungono la temperatura finale.

=== Dal filo al ramo del ponte

Con cavi lunghi alcuni metri il ponte può sbilanciarsi anche se le griglie sono perfettamente compensate. Lo schema di p. 83 si legge individuando prima i nodi in cui la corrente si divide. Un filo attraversato dalla corrente della griglia fa parte del ramo. Un filo che va soltanto all'ingresso del voltmetro porta idealmente corrente nulla. Un filo comune a tutto il ponte modifica invece la tensione disponibile per l'eccitazione.

#nota("Convenzione per gli schemi delle pp. 84–91")[
Indichiamo con $V$ l'alimentazione e con $E$ la lettura, in volt. Nei primi disegni $R_1$ è in alto a destra, $R_2$ in basso a destra. Per ottenere il segno positivo del ramo 1 nelle formule leggiamo il potenziale sinistro meno il destro. Aumentando $R_1$ scende il potenziale destro. Il simbolo del voltmetro da solo non assegna la polarità.
]

Sia $S$ l'insieme dei fili in serie con una griglia. Indichiamo con $R_(c i)$ la resistenza iniziale del filo $i$ e con $beta_i$ il suo coefficiente termico relativo. Il ramo a riposo vale $R_0+r_S$, dove $r_S$ è la somma delle resistenze dei fili. Per piccoli incrementi di temperatura la variazione della serie è la somma delle variazioni individuali. Dividiamola per il valore dell'intero ramo e poi per $K$, come se fosse dovuta a una griglia ideale.
$ r_S=sum_(i in S) R_(c i), quad
 t_S=(sum_(i in S) R_(c i) beta_i Delta T_i)/(K(R_0+r_S))
 =1/K r_S/(R_0+r_S) beta_c Delta T . $ <fili>
L'ultima uguaglianza vale a coefficiente e salto termico comuni. La quantità $t_S$ è indicata nelle slide con $epsilon_(a c)$ seguito dagli indici dei fili. L'uscita dovuta ai cavi si trova moltiplicando la somma alternata dei $t_S$ per $V K/4$ per partitori inizialmente simmetrici. Se questa ipotesi cade si devono usare i pesi di @pesi-ponte con gli indici adattati.

*Effetto sulla sensibilità.* Se varia anche la griglia, il contributo meccanico al numeratore è $K R_0 epsilon_"m"$. Normalizzando allo stesso modo,
$ (Delta R_"ramo")/(R_0+r_S) approx K (lambda_S epsilon_"m"+t_S),
 quad lambda_S=R_0/(R_0+r_S) . $ <attenuazione-cavi>
Qui $lambda_S$ è il fattore di attenuazione della sensibilità, distinto dal simbolo per il GF a p. 69. Una coppia di rami identici può cancellare la deriva a vuoto pur conservando $lambda_S<1$. Si può verificare questo effetto applicando un carico noto dopo l'azzeramento.

=== Quarto di ponte a due e a tre fili

Confrontiamo il punto in cui termina la linea centrale nella @fig-duefili e nella @fig-trefili. A due fili il nodo di misura è vicino allo strumento. A tre fili si trasferisce il punto di lettura fino al morsetto della griglia.

#grid(columns:(1fr,1fr),gutter:10pt,
 align(horizon)[#ill("duefili", 100%, [Ritorno in serie alla griglia. Fonte 02-02, pp. 84–85.]) <fig-duefili>],
 align(horizon)[#ill("trefili", 100%, [Presa remota sul filo 3. Fonte 02-02, p. 86.]) <fig-trefili>])

*A due fili.* Il percorso dall'alto al nodo di misura attraversa il filo 1, la griglia e il filo 2. La resistenza dei due fili sbilancia già il ponte a temperatura iniziale se tutti i resistori valgono $R_0$. Ponendo $r=R_(c 1)+R_(c 2)$, la lettura a riposo è $E/V=1/2-R_0/(2R_0+r)=r/(2(2R_0+r))$. Sottrarre questo offset non impedisce a $r$ di cambiare. Per la p. 84 $Delta r=r beta_c Delta T$. Dalla @fili si ottiene il risultato di p. 85,
$ t_(12)=((R_(c 1)+R_(c 2)) beta_c Delta T)/(K(R_0+R_(c 1)+R_(c 2))), quad E_"err" approx (V K)/4 t_(12) . $ <due-cavi>
Il fattore un quarto vale dopo ripristino della simmetria dei partitori oppure in buona approssimazione per $r << R_0$. Con il solo azzeramento digitale la derivata dà $E_"err"/V approx (R_0 Delta r)/(2R_0+r)^2$.

*A tre fili.* Ora il filo 1 è in serie con $R_1$, il 2 con $R_2$ e il 3 porta il potenziale del nodo remoto al voltmetro. Per indicare un solo filo usiamo il suo indice. Con uguali salti termici
$ E_"err" approx (V K)/4 (t_1-t_2)
 = V/4 (R_(c 1)/(R_0+R_(c 1))-R_(c 2)/(R_0+R_(c 2))) beta_c Delta T . $ <tre-cavi>
I pedici dei $t$ in questa espressione si riferiscono ai cavi. A parità di resistenze e percorsi termici la parentesi si annulla. A vuoto la cancellazione è esatta anche per variazioni finite uguali, perché il punto medio destro rimane a $V/2$. Se l'ingresso assorbe corrente, sul terzo filo compare una caduta. Il confronto d'impedenza di @carico va applicato all'intera sorgente vista dal voltmetro.

*Esempio costruito.* Con $R_0=120$ Ω, $K=2$, due fili da 1 Ω, $beta_c="0,004" " K"^(-1)$ e $Delta T=10$ K la serie aumenta di 0,08 Ω. A due fili si hanno $t_(12)="0,08"/(2 dot 122) approx 328 dot 10^(-6)$ e circa 820 µV a 5 V. A tre fili i due termini sono entrambi $"0,04"/(2 dot 121) approx 165 dot 10^(-6)$ e si cancellano. La sensibilità meccanica è però moltiplicata per $120/121 approx "0,9917"$. Se soltanto il primo filo si riscalda di 10 K rimangono circa 413 µV. Il cablaggio funziona per simmetria termica, non per il semplice conteggio dei conduttori.

=== Mezzo ponte con griglie separate o vicine

Osserviamo la biforcazione della diagonale nella @fig-quattromezzo. La giunzione fra i rami è presso il voltmetro. Nella @fig-tremezzo è invece sul pezzo e i due terminali interni delle griglie possono essere uniti localmente.

#grid(columns:(1fr,1fr),gutter:10pt,
 align(horizon)[#ill("quattromezzo", 100%, [Due coppie di collegamenti. Fonte 02-02, p. 87.]) <fig-quattromezzo>],
 align(horizon)[#ill("tremezzo", 100%, [Presa remota sul filo 2. Fonte 02-02, p. 88.]) <fig-tremezzo>])

A quattro fili il ramo superiore contiene la coppia 1, 2 e quello inferiore la coppia 3, 4. In @fili si sostituiscono quindi $r_(12)=R_(c 1)+R_(c 2)$ e $r_(34)=R_(c 3)+R_(c 4)$. A tre fili rimangono in serie alle griglie soltanto 1 e 3. Il filo di lettura è ora il 2. Applicando il segno positivo del ramo alto e quello negativo del ramo basso si ha
$ E_"err,4" approx (V K)/4 (t_(12)-t_(34)), quad
 E_"err,3" approx (V K)/4 (t_1-t_3) . $ <mezzo-cavi>
Se le due griglie sono lontane può essere utile riportarne separatamente i terminali allo strumento. Quando sono vicine si risparmia un conduttore con il secondo collegamento. In quest'ultimo caso la resistenza di un eventuale tratto lungo fra le griglie tornerebbe però a far parte del partitore. A parità di diametro e materiale, percorsi più lunghi hanno resistenza maggiore per la stessa legge che ha portato a @resistivita.

Per griglie con deformazioni opposte $+epsilon$ e $-epsilon$ e uguale attenuazione $lambda_S$, i termini meccanici danno $E_"m"/V approx K lambda_S epsilon/2$ mentre i termini termici dei fili uguali si sottraggono. Una differenza di attenuazione fra i rami lascia passare anche parte di una deformazione meccanica comune. Questo sarà importante quando occorrerà distinguere trazione e flessione.

=== Ponte intero a otto fili

La @fig-ottofili rappresenta lo stesso ponte di quattro resistenze in forma distesa. Gli archetti sono scavalcamenti senza contatto elettrico. I punti neri indicano invece le giunzioni. Seguire le due linee di alimentazione prima di individuare la diagonale evita di interpretare le quattro griglie come una sola serie.

#ill("ottofili", 62%, [Quattro griglie riportate separatamente allo strumento. Fonte 02-02, p. 89.]) <fig-ottofili>

Dal positivo della sorgente si raggiunge la giunzione fra i fili 2 e 3. Da lì il primo partitore attraversa la griglia 1, incontra il nodo sinistro del voltmetro fra i fili 1 e 8, poi attraversa la griglia 4. L'altro percorso attraversa le griglie 2 e 3 con presa fra i fili 4 e 5. Entrambi terminano alla giunzione fra 6 e 7. Per dare segno positivo a un incremento di $R_1$ si legge qui il potenziale del secondo punto medio meno quello del primo.

Per ogni griglia i due fili portano la stessa corrente. Alla prima si associa la coppia 1, 2 e così via fino alla quarta, cui corrisponde la coppia 7, 8. La p. 90 applica a ciascuna coppia la stessa costruzione della @due-cavi. Per coefficiente e temperatura comuni si ottiene
$ t_(i j)=((R_(c i)+R_(c j)) beta_c Delta T)/(K(R_0+R_(c i)+R_(c j))), quad
 E_"err" approx (V K)/4 (t_(12)-t_(34)+t_(56)-t_(78)) . $ <otto-cavi>
È sufficiente che le somme dei contributi positivi e negativi siano uguali al primo ordine. L'uguaglianza di tutte e quattro le coppie realizza questa condizione in modo immediato. Se invece si riscalda la sola coppia 5, 6, il suo contributo entra con lo stesso segno di quello della prima griglia.

=== Ponte intero locale a quattro fili

Nella @fig-quattrointero il ponte è chiuso presso le griglie. Dei quattro fili che lo raggiungono, il primo e il terzo portano corrente di alimentazione, il secondo e il quarto misurano i potenziali dei punti intermedi. La p. 91 propone il solo schema. Ricaviamo la conseguenza sulla sensibilità.

#ill("quattrointero", 71%, [Alimentazione e lettura separate, ponte remoto. Fonte 02-02, p. 91.]) <fig-quattrointero>

*Ricostruzione circuitale.* Con voltmetro ideale i fili 2 e 4 non introducono cadute. Visto dalla sorgente, il ponte è il parallelo della serie di sinistra $R_4+R_3$ e della serie di destra $R_1+R_2$. A riposo con quattro griglie uguali ciascuna serie vale $2R_0$, dunque il parallelo vale $R_0$. La corrente totale è $I=V/(R_(c 1)+R_"eq"+R_(c 3))$. Moltiplicando per il carico equivalente troviamo l'eccitazione effettiva,
$ R_"eq"=((R_4+R_3)(R_1+R_2))/(R_1+R_2+R_3+R_4),
 quad E_b=V R_"eq"/(R_(c 1)+R_"eq"+R_(c 3)) . $ <eccitazione-cavi>
Con un ponte da 120 Ω e due fili di alimentazione da 1 Ω, 5 V alla sorgente diventano $5 dot 120/122 approx "4,918"$ V sul ponte. Un rapporto di 2 mV/V produce circa 9,84 mV. A equilibrio il segnale differenziale è comunque nullo. Sotto carico, se i fili si riscaldano, il divisore cambia e con esso il segnale. Dividere per la sola tensione a monte non elimina questa variazione. Per una misura raziometrica occorre sapere quale tensione viene effettivamente usata come riferimento.

=== Isolamento e diagnosi di un errore

Supporto e collante devono trasmettere la deformazione mantenendo la griglia elettricamente isolata. La p. 92 indica per l'isolamento verso massa almeno l'ordine delle migliaia di MΩ. Distinguiamo il valore misurato verso massa da una resistenza parassita direttamente ai capi della griglia. L'effetto di una dispersione verso massa dipende dal punto di connessione e dal riferimento del circuito.

*Caso limite calcolabile.* Se una resistenza $R_p$ chiude un percorso in parallelo alla griglia, a parità di tensione le due correnti si sommano. Da $1/R'=1/R_0+1/R_p$ otteniamo $R'=R_0 R_p/(R_0+R_p)$. Sottraendo $R_0$ e dividendo per $R_0$ resta $-R_0/(R_0+R_p)$. Il segno è negativo, come per una compressione con $K>0$. Per $R_0=120$ Ω e $R_p=10^9$ Ω il modulo relativo è circa $"1,2" dot 10^(-7)$. Una riduzione dell'isolamento aumenta l'errore.

La stessa pagina attribuisce all'installazione un'incertezza aggiuntiva indicativa di circa ±1–3%. Non specifica una distribuzione statistica né la grandezza di normalizzazione. Sarebbe improprio usarla automaticamente come deviazione standard. Contro l'accoppiamento di campi elettrici e magnetici vengono indicati cavi schermati e rivestimenti protettivi. Una schermatura non corregge la resistenza serie dei fili.

#nota("Prova ragionata sulla pinza")[
Confrontiamo lo zero e la lettura con un carico campione prima e dopo il riscaldamento. Se si sposta lo zero, controlliamo differenze termiche fra i rami e dispersioni. Se cambia soprattutto la differenza tra lettura carica e scarica, controlliamo l'eccitazione locale e l'attenuazione. Le due osservazioni orientano la diagnosi ma non identificano da sole una causa univoca. Resta ora da scegliere dove montare le griglie per escludere i carichi indesiderati.
]

== Selezionare trazione o flessione con il cablaggio
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 93–113 / loc. 30–50")

=== Come risalire dalla deformazione al carico

Un dito robotico esercita una forza lungo una barretta sensibile. Se la linea d'azione passa per il centro della sezione, la barretta si allunga o si accorcia. Se passa a lato, la stessa forza produce anche un momento. Una griglia sulla faccia più tesa risponderà a entrambi. Per separare i contributi dobbiamo sapere quali deformazioni rimangono uguali e quali cambiano segno passando da un punto all'altro della sezione.

Partiamo dal provino di @fig-provino. Confrontiamo la lunghezza $L$ e il diametro $D$ di riferimento con quelli sotto la forza assiale $F_l$. In trazione l'allungamento $Delta L$ è positivo e, nel caso disegnato, $Delta D$ è negativo. La @fig-sforzo mette in relazione la deformazione longitudinale in ascissa con la tensione normale in ordinata.

#grid(columns:(1fr,1.35fr),gutter:12pt,
 align(horizon)[#ill("provino", 57%, [Allungamento e contrazione. Fonte 02-02, p. 93.]) <fig-provino>],
 align(horizon)[#ill("sforzo", 82%, [Tratto lineare e successiva risposta del materiale. Fonte 02-02, p. 93.]) <fig-sforzo>])

Indichiamo con $A$ l'area iniziale resistente. Se la tensione normale è uniforme, integrarla su $A$ dà $F_l=sigma A$. Lontano dai punti di applicazione della forza adottiamo questo modello per un provino omogeneo in trazione centrata. La p. 93 usa $epsilon_a$ per la deformazione assiale. Adottiamo $epsilon_l$ perché da p. 96 la lettera $a$ a pedice designa la deformazione apparente.
$ sigma=F_l/A, quad epsilon_l=(Delta L)/L, quad epsilon_t=(Delta D)/D, quad
 nu=-epsilon_t/epsilon_l, quad E=sigma/epsilon_l . $ <assiale>

Le deformazioni e il coefficiente di Poisson $nu$ sono adimensionali. Il segno meno rende positivo $nu$ nel caso di contrazione sotto trazione. Il valore tipico 0,3 della p. 93 è indicativo. Qui $E$ è il modulo di Young in Pa, ossia N/m². È la pendenza del segmento verde della curva, per il quale $sigma=E epsilon_l$. Il rapporto fra ordinata e ascissa coincide con la pendenza perché il segmento passa per l'origine. Oltre quel tratto la curva cambia inclinazione, raggiunge un massimo e poi scende. Il rapporto secante e la pendenza locale possono essere diversi. Il disegno privo di scale numeriche non consente di assegnare un carico di snervamento o una soglia di rottura.

Nel tratto lineare si ricava $F_l=E A epsilon_l$. Il prodotto $E A$ ha dimensione di forza. La rigidezza rispetto allo spostamento è invece $F_l/(Delta L)=(E A)/L$ in N/m. A parità di forza, materiale e area, allungare il provino aumenta lo spostamento totale senza aumentare la deformazione locale uniforme. Per aumentare la sensibilità in deformazione si può ridurre l'area resistente, verificando di restare nel campo lineare.

=== Sforzo normale e momenti flettenti

La @fig-carichi riunisce le azioni elementari. La forza assiale $N$ è diretta lungo il pezzo. Le frecce curve individuano la torsione $M_t$ e le flessioni intorno a due assi trasversali. Le pp. 95–96 introducono $epsilon_N$, $epsilon_(M x)$ ed $epsilon_(M y)$ come contributi di $N,M_(f x),M_(f y)$. Le combinazioni delle pp. 98–106 sviluppano esplicitamente la flessione attorno a $x$. Per la torsione servirebbe considerare anche il taglio e l'orientazione delle griglie rispetto a esso.

#ill("carichi", 52%, [Sforzo normale e momenti alle estremità. Fonte 02-02, p. 96.]) <fig-carichi>

*Ricostruzione dalla meccanica della trave.* Consideriamo una trave prismatica a sezione omogenea. Siano $z$ l'asse longitudinale e $x,y$ assi principali baricentrici della sezione. In piccola flessione assumiamo che sezioni piane restino piane e trascuriamo la deformazione a taglio. La differenza fra gli spostamenti assiali di due sezioni vicine è allora una traslazione più due contributi lineari nelle distanze dagli assi. Dividendo per la distanza iniziale fra le sezioni, la deformazione ha forma $epsilon_z=epsilon_0+c_y y+c_x x$. I coefficienti $c_y,c_x$ hanno dimensione di inverso di una lunghezza.

Sulla faccia con normale positiva a $z$ assumiamo trazione positiva. Il momento della forza elementare $sigma_z dif A$ parallela a $z$ ha componenti $y sigma_z dif A$ lungo $x$ e $-x sigma_z dif A$ lungo $y$. Con questa convenzione
$ N=integral_A sigma_z dif A, quad M_(f x)=integral_A y sigma_z dif A,
 quad M_(f y)=-integral_A x sigma_z dif A . $ <risultanti-trave>
Sostituiamo $sigma_z=E epsilon_z$. Poiché gli assi passano per il baricentro, gli integrali di $x$ e $y$ sono nulli. Poiché sono principali si annulla anche l'integrale di $x y$. Definiamo $I_x=integral_A y^2 dif A$ e $I_y=integral_A x^2 dif A$, momenti secondi di area in m⁴. Rimangono $N=E A epsilon_0$, $M_(f x)=E I_x c_y$ e $M_(f y)=-E I_y c_x$. Ricavando i tre coefficienti e sostituendoli si ottiene
$ epsilon_z (x,y)=N/(E A)+(M_(f x) y)/(E I_x)-(M_(f y) x)/(E I_y) . $ <deformazione-trave>
Ogni addendo è adimensionale. Nel termine flettente sia il numeratore sia il denominatore hanno unità N m². L'effetto del momento cresce allontanandosi dall'asse neutro della flessione considerata. Sulla linea $x=0$ scompare il contributo di $M_(f y)$.

=== Come si costruisce una combinazione di misura

Prendiamo due punti $P_+=(0,h)$ e $P_-=(0,-h)$, con $h>0$. Poniamo $a=N/(E A)$ e $b=(M_(f x) h)/(E I_x)$. Per $b>0$ la prima faccia è quella che la sola flessione allunga. Se $a>b>0$, entrambe le facce sono tese e la differenza fra le letture permette ugualmente di misurare la flessione.

Indichiamo con $L_+,L_-$ le letture equivalenti in deformazione delle due griglie longitudinali e con $T_+,T_-$ quelle delle griglie orientate trasversalmente sulle stesse facce. Supponiamo uno stato locale di tensione monoassiale e una deriva apparente comune $t$. Prima si ruota la direzione di misura applicando la contrazione di Poisson alla deformazione meccanica, poi si aggiunge la deriva.
$ L_+=a+b+t, quad L_-=a-b+t, quad
 T_+=-nu(a+b)+t, quad T_-=-nu(a-b)+t . $ <facce>
Moltiplicare anche $t$ per $-nu$ significherebbe interpretare una deriva elettrica come se fosse causata da uno sforzo normale. Una compensatrice scarica legge invece soltanto $t$.

Nei disegni successivi il numero vicino alla griglia ne determina la posizione elettrica nella @fig-nodi. Chiamiamo $epsilon_T$ la deformazione equivalente combinata indicata dalle slide. L'indice maiuscolo distingue questa quantità dalla contrazione trasversale $epsilon_t$. Con la diagonale positiva a destra, resistenze iniziali uguali, cavi ideali e lo stesso $K$ si ha dalla @somma
$ epsilon_T=epsilon_1-epsilon_2+epsilon_3-epsilon_4,
 quad (Delta E_0)/E_b approx K/4 epsilon_T . $ <combinazione>
Un resistore di completamento stabile dà zero nella somma. Una griglia scarica ma sensibile alla temperatura dà $t$. Un ramo mancante nella formula corrisponde a un incremento nullo, non a una resistenza nulla nel circuito.

=== Cinque soluzioni per la trazione

Confrontiamo le prime due soluzioni delle pp. 98–99. Nella @fig-trazuno tutta l'informazione arriva da una sola superficie. Nella @fig-trazdue la seconda griglia è sul tassello a lato, meccanicamente separato.

#grid(columns:(1fr,1fr),gutter:10pt,
 align(horizon)[#ill("trazuno", 98%, [Una griglia longitudinale. Fonte 02-02, p. 98.]) <fig-trazuno>],
 align(horizon)[#ill("trazdue", 98%, [Seconda griglia scarica. Fonte 02-02, p. 99.]) <fig-trazdue>])

*1. Quarto di ponte.* Con $epsilon_1=L_+$ si legge $epsilon_T=a+b+t$. Se si interpreta tutta la lettura come trazione, la stima $E A epsilon_T$ differisce da $N$ di $E A(b+t)$. Anche una taratura perfetta in trazione centrata non protegge da una successiva eccentricità del carico.

*2. Mezzo ponte con compensatrice.* Con $epsilon_2=t$ la differenza è $L_+-t=a+b$. Scompare la deriva comune. L'errore in forza dovuto al momento rimane $E A b$. Il tassello non si flette insieme al provino e quindi non fornisce alcuna informazione per stimare $b$.

La terza soluzione nella @fig-traztre sfrutta la contrazione. La quarta nella @fig-trazquattro sfrutta invece la simmetria delle facce. Le due scelte risolvono problemi diversi.

#grid(columns:(1fr,1fr),gutter:10pt,
 align(horizon)[#ill("traztre", 92%, [Coppia ortogonale sulla prima faccia. Fonte 02-02, p. 100.]) <fig-traztre>],
 align(horizon)[#ill("trazquattro", 92%, [Due griglie attive e due sul tassello. Fonte 02-02, p. 101.]) <fig-trazquattro>])

*3. Due orientazioni sulla stessa faccia.* Si collega $L_+$ al ramo 1 e $T_+$ al 2. Espandendo la differenza si trova $a+b+t-(-nu a-nu b+t)=(1+nu)(a+b)$. Per $nu="0,30"$ la sensibilità alla forza aumenta del 30% rispetto alla soluzione 2. Cresce dello stesso fattore anche quella al momento. Dividere per $1+nu$ restituisce ancora $a+b$.

*4. Due longitudinali e due compensatrici.* La griglia 3 sente la flessione con segno opposto alla 1. Le griglie 2 e 4 sono scariche. Perciò $epsilon_T=(a+b+t)-t+(a-b+t)-t=2a$. I rami che sommano elettricamente sono quelli delle due griglie fisicamente opposte. Le compensatrici riproducono la deriva delle griglie attive. Se il tassello ha una temperatura differente rimane il doppio dello scarto termico fra pezzo e tassello.

*5. Quattro griglie attive.* Nella @fig-trazcinque la griglia 3 è ancora longitudinale. Al posto delle compensatrici montiamo le trasversali 2 e 4 sul pezzo. Associamo ogni longitudinale alla trasversale della stessa faccia.

#ill("trazcinque", 47%, [Coppie 1, 2 e 3, 4 per la trazione. Fonte 02-02, p. 102.]) <fig-trazcinque>

La prima differenza è quella della soluzione 3. Nella seconda cambia il segno di $b$. Sommando,
$ epsilon_T=(L_+-T_+)+(L_--T_-)
 =(1+nu)(a+b)+(1+nu)(a-b)=2(1+nu)a . $ <trazione-mista>
Questa soluzione misura la trazione anche se sulla prima faccia la flessione è importante. Per $nu=0$ le trasversali fungono soltanto da riferimenti termici e si ritrova il risultato della soluzione 4. Per $nu$ incerto, la conversione in forza eredita invece un'incertezza dal fattore $1+nu$.

Se i due punti sono diametralmente opposti, anche fuori dalla linea $x=0$, entrambe le coordinate cambiano segno. Per @deformazione-trave si cancellano allora nella somma entrambi i contributi flettenti. Se i punti sono solo speculari rispetto a un asse, la coordinata che resta uguale può lasciare un momento indistinguibile da una forza assiale.

#pagebreak(weak:true)
=== Tre soluzioni per la flessione

L'obiettivo ora è annullare il contributo di $N$ e conservare quello di $M_(f x)$. Le stesse griglie di una misura assiale possono diventare sensibili alla flessione se si cambia il ramo a cui sono collegate. Nella @fig-flessuno contano i numeri 1 e 2 sulle facce opposte. Nella @fig-flessdue confrontiamo anche i numeri delle trasversali con la @fig-trazcinque.

#grid(columns:(1fr,1fr),gutter:10pt,
 align(horizon)[#ill("flessuno", 96%, [Longitudinali in rami adiacenti. Fonte 02-02, p. 104.]) <fig-flessuno>],
 align(horizon)[#ill("flessdue", 96%, [Trasversali 3 e 4 in ordine inverso rispetto alle facce. Fonte 02-02, p. 105.]) <fig-flessdue>])

*1. Mezzo ponte longitudinale.* La seconda griglia è sulla faccia opposta alla prima e occupa il ramo 2. La sottrazione dà $epsilon_T=L_+-L_-=(a+b+t)-(a-b+t)=2b$. Sia la trazione uniforme sia la temperatura comune scompaiono. Due griglie sulla stessa faccia, alla stessa distanza dall'asse neutro, annullerebbero anche la flessione.

*2. Ponte intero misto.* Colleghiamo nell'ordine $L_+,L_-,T_-,T_+$. Dalla coppia longitudinale otteniamo $2b$. Dalla coppia trasversale otteniamo $(-nu a+nu b+t)-(-nu a-nu b+t)=2 nu b$. Quindi
$ epsilon_T=(L_+-L_-)+(T_--T_+)=2b+2 nu b=2(1+nu)b . $ <flessione-mista>
Invertendo soltanto le trasversali si avrebbe $2(1-nu)b$. Anche questo ponte avrebbe uscita nulla a riposo. Una prova di zero da sola non rileva quindi un errore nell'ordine delle griglie.

*3. Ponte intero longitudinale.* La @fig-flesstre mostra due piste per faccia. Le griglie 1 e 3 sono sulla prima faccia, le 2 e 4 sull'altra. Assumiamo che i valori di deformazione siano uniformi sulla piccola zona occupata da ciascuna coppia.

#ill("flesstre", 44%, [Quattro longitudinali per la flessione. Fonte 02-02, p. 106.]) <fig-flesstre>

La somma è $L_+-L_-+L_+-L_-=4b$. Moltiplicando per $K/4$ resta $K b$. Per @deformazione-trave possiamo leggere direttamente la sensibilità in volt per newton metro e invertire la relazione,
$ (Delta E_0)/E_b approx (K h)/(E I_x) M_(f x), quad
 M_(f x) approx (E I_x)/(K h) (Delta E_0)/E_b . $ <momento-ponte>
Se un dito preme normalmente a una distanza nota $s$ dalla sezione strumentata, il modulo del momento è $abs(F) s$. La forza si trova dividendo per $s$. Se il contatto scorre e $s$ è ignoto, un solo momento non basta per determinare insieme intensità e posizione.

#pagebreak(weak:true)
*Controllo numerico costruito.* Usiamo $a=200$, $b=50$ e $t=30$, tutti in µm/m, con $nu="0,30"$. Dalla @facce otteniamo $L_+=280$, $L_-=180$, $T_+=-45$, $T_-=-15$ nelle stesse unità. Con 5 V e $K=2$ ogni µm/m di $epsilon_T$ produce $5 dot 2/4$ µV. Nella @tab-montaggi un trattino indica un resistore fisso e le quattro colonne di ramo seguono la numerazione delle slide.

#figure(table(columns:(1.35fr,1fr,1fr,1fr,1fr,1.7fr,1.2fr,1.2fr),
 table.header([Misura],[1],[2],[3],[4],[$epsilon_T$],[µm/m],[µV]),
 [Traz. 1],[$L_+$],[–],[–],[–],[$a+b+t$],[280],[700],
 [Traz. 2],[$L_+$],[$t$],[–],[–],[$a+b$],[250],[625],
 [Traz. 3],[$L_+$],[$T_+$],[–],[–],[$(1+nu)(a+b)$],[325],[812,5],
 [Traz. 4],[$L_+$],[$t$],[$L_-$],[$t$],[$2a$],[400],[1000],
 [Traz. 5],[$L_+$],[$T_+$],[$L_-$],[$T_-$],[$2(1+nu)a$],[520],[1300],
 [Fless. 1],[$L_+$],[$L_-$],[–],[–],[$2b$],[100],[250],
 [Fless. 2],[$L_+$],[$L_-$],[$T_-$],[$T_+$],[$2(1+nu)b$],[130],[325],
 [Fless. 3],[$L_+$],[$L_-$],[$L_+$],[$L_-$],[$4b$],[200],[500]),
 caption:[Otto montaggi delle pp. 98–106 di 02-02. Deformazioni combinate e uscite calcolate al primo ordine per lo stesso stato di carico.]) <tab-montaggi>

La lettura di 500 µV nell'ultima riga non implica una sensibilità a flessione inferiore a quella a trazione della quinta riga. L'esempio ha $a=4b$. Per confrontare le sensibilità occorre fissare la grandezza d'ingresso. A parità di $b$ i tre montaggi per flessione danno rapporti $2:"2,6":4$ fra le uscite. Se le due facce hanno derive diverse, nella prima soluzione per flessione rimane $t_+-t_-$, nella terza $2(t_+-t_-)$. Nella seconda, invece, i termini termici si cancellano anche localmente se le due orientazioni sulla stessa faccia hanno deriva identica.

=== Esercizio svolto. Progettare la misura sul tubo

Le pp. 108–112 pongono due domande. Come collegare quattro griglie per misurare la forza assiale su un tubo eliminando flessione e temperatura? Quale forza produce una variazione di uscita di 10,0 mV con alimentazione di 10,0 V? Nella @fig-tubo riconosciamo il diametro esterno $D=26$ mm e quello interno $d="20,32"$ mm. La @fig-viste mostra le facce superiore e inferiore viste dall'esterno. La @fig-pontetubo fissa la posizione elettrica di ciascuna griglia.

#grid(columns:(.54fr,1.45fr,1fr),gutter:10pt,
 align(horizon)[#ill("tubo", 88%, [Sezione anulare. Fonte 02-02, p. 108.]) <fig-tubo>],
 align(horizon)[#ill("viste", 91%, [Vista superiore e inferiore. Fonte 02-02, p. 110.]) <fig-viste>],
 align(horizon)[#ill("pontetubo", 98%, [Ponte completo. Fonte 02-02, p. 111.]) <fig-pontetubo>])

*Scelta del montaggio.* Il materiale ha $E=205$ GPa e $nu="0,30"$. Le quattro griglie hanno $R_0=120$ Ω e $K="2,055"$. Usiamo la quinta configurazione di trazione. Le piste lunghe di 1 e 3 sono parallele all'asse del tubo, quelle di 2 e 4 seguono la direzione circonferenziale. Sul lato superiore si trovano 1 e 2, sull'inferiore 3 e 4. La 1 e la 3 occupano i due rami positivi del ponte.

La vista di p. 110 distanzia le piste per mostrarne la disposizione. Se i momenti cambiano lungo il tubo, importa che le due longitudinali siano alla stessa ascissa fra loro e che lo siano le due trasversali fra loro. Per la forza centrata assumiamo $N=F$ costante. Dalla @facce e dalla @trazione-mista rimane $epsilon_T=2(1+nu)epsilon_l$. Le quattro variazioni resistive di p. 111 scritte come $K epsilon_l$, $-K nu epsilon_l$, $K epsilon_l$, $-K nu epsilon_l$ sono relative e descrivono il solo contributo assiale. In presenza di flessione e temperatura sono le combinazioni, non le singole griglie, a rifiutare i disturbi.

*Inversione della lettura.* Identifichiamo $V_i=E_b$ e $Delta V_o=Delta E_0$. Il rapporto è $eta=(10 dot 10^(-3))/10=10^(-3)$, cioè 1 mV/V. Nella @combinazione il 2 della somma delle due facce semplifica il 4 del ponte. Ricavando l'incognita come a p. 113,
$ eta approx K/2 (1+nu) epsilon_l, quad
 epsilon_l approx (2 eta)/(K(1+nu))=(2 dot 10^(-3))/("2,055" dot "1,30") approx "748,643" dot 10^(-6) . $ <tubo>
La resistenza nominale si è semplificata perché il ponte risponde a variazioni relative. Per un controllo fisico, $K epsilon_l approx "0,00153846"$ dà un aumento di circa 0,1846 Ω su ogni longitudinale e una diminuzione di circa 0,0554 Ω su ogni trasversale. Il segno dell'uscita è positivo.

*Dalla deformazione alla forza.* Sottraiamo le aree dei due dischi, senza confondere diametri e raggi. Un mm² vale $10^(-6)$ m². Possiamo quindi usare direttamente il modulo in pascal dopo la conversione,
$ A=pi/4 (D^2-d^2) approx "206,63637" " mm"^2, quad
 F=sigma A=E epsilon_l A approx "31 712,86" " N" . $ <forza-tubo>
Il prodotto numerico in unità SI è $(205 dot 10^9)("748,643" dot 10^(-6))("206,63637" dot 10^(-6))$. La tensione normale è circa 153,47 MPa. In unità coerenti sono 153,47 N/mm² e il prodotto per circa 207 mm² dà poco più di 31 kN. Per giustificare l'ipotesi elastica in un'applicazione servirebbe confrontare la tensione con i limiti del materiale. Il solo modulo di Young non li determina.

#nota("Perché a p. 113 si leggono 31 711 N?")[
Arrotondando la deformazione a 748,6 µm/m prima di moltiplicare si ottengono 31 711,04 N. Conservando tutte le cifre nel modello lineare si ottengono 31~712,86 N. I due valori concordano alla precisione dei dati. Per l'esercizio si può indicare *circa 31,7 kN in trazione*.
]

=== Quanto incide la linearizzazione del circuito?

*Approfondimento.* Isoliamo l'errore del ponte imponendo trazione centrata, deriva nulla e griglie perfettamente lineari. Poniamo $x=K epsilon_l$. Nella numerazione di p. 111 abbiamo $R_1=R_3=R_0(1+x)$ e $R_2=R_4=R_0(1-nu x)$. I due denominatori dei partitori di @ponte sono uguali a $R_0[2+(1-nu)x]$. La differenza fra i numeratori è $R_0(1+nu)x$. Perciò
$ eta=((1+nu)x)/(2+(1-nu)x), quad
 2 eta=x(1+nu-(1-nu)eta), quad
 epsilon_l=(2 eta)/(K(1+nu-(1-nu)eta)) . $ <tubo-esatto>

Per $eta$ piccolo rispetto a $(1+nu)/(1-nu)$ si ritrova @tubo. Per $eta="0,001"$ la deformazione richiesta diventa circa 749,046 µm/m e la forza circa 31 730 N. La differenza di circa 17 N rispetto al calcolo lineare senza arrotondamenti è dovuta al divisore resistivo. Inserendo invece la deformazione del modello lineare nei partitori esatti si ottengono circa 9,9946 mV. Questa verifica separa l'errore del circuito da quello di arrotondamento. Non quantifica le incertezze reali di geometria, orientazione, adesione e temperatura.

Il segnale da acquisire è dunque dell'ordine dei millivolt anche con una forza di decine di kilonewton. I due nodi sono vicini a 5 V e si spostano di pochi millivolt in versi opposti. Lo stadio successivo deve misurarne la differenza senza alterare le correnti nei partitori.

#pagebreak(weak:true)
== Campionare senza caricare il ponte
#fonte("02-02_Force_Sensing_pp064-117.pdf · orig. 114–117 / loc. 51–54   •   02-03_Force_Sensing_pp118-166.pdf · orig. 118–130 / loc. 1–13")

=== Da una tensione continua nel tempo a una sequenza

Nella @fig-daq il sensore a sinistra fornisce un segnale elettrico. La scheda di acquisizione (_data acquisition_, DAQ) lo condiziona e lo converte da analogico a digitale. Il bus collega la scheda al calcolatore. Le frecce in entrambi i versi ricordano che, oltre a ricevere dati, il programma può configurare il dispositivo tramite il driver. Il tempo in cui il programma legge un gruppo di dati può essere diverso dagli istanti in cui sono state eseguite le singole misure.

#ill("daq", 87%, [Dalla cella al software. Il bordo colorato individua il condizionamento analogico. Fonte 02-02, pp. 115 e 117.]) <fig-daq>

Il campionamento sceglie gli istanti di osservazione. La quantizzazione assegna una delle ampiezze rappresentabili. Si può sbagliare la prima operazione anche avendo moltissimi bit per la seconda. Prima di scegliere il filtro in ingresso chiediamoci quali frequenze saranno distinguibili dopo il campionamento.

Sia $x(t)$ la tensione in volt. Un campionatore ideale uniforme restituisce $x[n]=x(n T_s)$ per $n$ intero, con periodo $T_s>0$ in secondi. La frequenza di campionamento $f_s$ conta i campioni al secondo. La pulsazione $omega_s$ misura lo stesso ritmo in radianti al secondo. Definiamo la frequenza e la pulsazione di Nyquist
$ f_s=1/T_s, quad omega_s=2 pi f_s, quad f_N=f_s/2, quad omega_N=omega_s/2=pi/T_s . $ <nyquist>

Per una sinusoide di pulsazione $omega$ la fase avanza di $omega T_s$ a ogni campione. Sostituendo $omega+k omega_s$, con $k$ intero, si aggiungono esattamente $2 pi k$ a ogni passo. Tutti i campioni rimangono identici. L'ambiguità è dunque una proprietà dei dati disponibili anche con misure perfette.

Nella @fig-repliche osserviamo prima il triangolo superiore. L'ascissa rappresenta la pulsazione $omega$ con segno e l'ordinata il modulo della trasformata di Fourier. Il massimo è normalizzato a 1. Lo spettro si annulla fuori dall'intervallo da $-omega_c$ a $omega_c$. Il simbolo $omega_c$ a p. 116 indica il limite della banda del segnale, che chiameremo anche $omega_M$. Non è necessariamente il taglio a −3 dB del filtro fisico.

#ill("repliche", 64%, [Spettro limitato in banda e copie dopo il campionamento ideale. Fonte 02-02, p. 116.]) <fig-repliche>

#pagebreak(weak:true)
=== Perché compaiono le repliche

*Ricostruzione della figura.* Usiamo la convenzione $X(j omega)=integral_(-infinity)^infinity x(t) e^(-j omega t) dif t$, con $j^2=-1$. Rappresentiamo il campionatore con un treno di impulsi di Dirac di area unitaria distanti $T_s$. Moltiplicare $x(t)$ per questo treno lascia impulsi pesati dai campioni. In un periodo centrato su zero c'è un solo impulso. Il coefficiente di Fourier di ordine $k$ del treno è quindi $1/T_s$ volte l'integrale di $delta(t)e^(-j k omega_s t)$ su quel periodo. L'impulso seleziona il valore dell'esponenziale a zero, cioè 1, per ogni $k$.

La serie del treno è allora una somma di esponenziali $e^(j k omega_s t)$ con identico coefficiente. Moltiplicando per $x(t)$, nell'integrale della trasformata gli esponenti si combinano in $-j(omega-k omega_s)t$. Ciascun termine trasla lo spettro di $k omega_s$. Nel senso delle distribuzioni si ottiene
$ x_s (t)=sum_(n in ZZ) x(n T_s) delta(t-n T_s), quad
 X_s (j omega)=1/T_s sum_(k in ZZ) X(j(omega-k omega_s)) . $ <spettro-campionato>
Il grafico inferiore della @fig-repliche mostra i centri $0,plus.minus omega_s,plus.minus 2 omega_s$. Ogni copia conserva la larghezza $2 omega_c$ e, quando è separata dalle altre, il picco vale $1/T_s$, indicato con $1/T$ nella figura. È il coefficiente del treno ideale. Il singolo campione di tensione non viene amplificato di quel fattore. Il simbolo con asterisco della figura designa lo spettro campionato, qui indicato col pedice $s$.

L'estremo destro della copia centrale è $omega_c$. L'estremo sinistro della prima copia positiva è $omega_s-omega_c$. Per lasciare un intervallo libero fra i due imponiamo
$ omega_c<omega_s-omega_c quad <=> quad omega_s>2 omega_c quad <=> quad f_s>2 f_c . $ <shannon>
Per un segnale limitato in banda base, campioni uniformi ideali ed estensione temporale illimitata, si può isolare la copia centrale con un passa-basso ideale di guadagno $T_s$ in banda e recuperare lo spettro iniziale. Questa è la costruzione del teorema di campionamento usata nella lezione. Il margine fra la banda utile e Nyquist consente al filtro reale di raccordare banda passante e attenuata.

*Caso limite.* Con $f_s=2 f_c$ una sinusoide $sin(2 pi f_c t)$ campionata a partire da zero dà $sin(pi n)=0$ per ogni intero. I campioni possono quindi nascondere una componente esattamente al bordo. Se le copie si sovrappongono si sommano gli spettri complessi, non necessariamente i loro moduli. Il ripiegamento in banda (_aliasing_) può alterare tanto l'ampiezza quanto la fase osservata.

*Esempio costruito.* Con $f_s=2000$ Hz risulta $T_s="0,5"$ ms e $f_N=1000$ Hz. Un disturbo cosinusoidale a 1960 Hz produce $cos(2 pi n-(2 pi 40 n)/2000)=cos((2 pi 40 n)/2000)$. I campioni sono quelli di un coseno a 40 Hz, dentro una banda utile fino a 50 Hz. Un filtro digitale che sopprima questa componente eliminerebbe anche un'oscillazione meccanica autentica a 40 Hz. Occorre attenuare il disturbo prima dell'operazione di campionamento che lo rende indistinguibile. Nei convertitori con sovracampionamento distingueremo il ritmo interno da quello dei dati forniti in uscita.

#pagebreak(weak:true)
=== Che cosa deve fare il condizionamento

Torniamo al riquadro di @fig-daq evidenziato a p. 117. Per preparare la misura le pp. 118–119 distinguono tre funzioni che spesso convivono nello stesso circuito.

*Filtrare.* Un passa-basso conserva le variazioni lente e può mantenere la componente continua della forza di presa. Un passa-alto attenua la continua e può isolare le vibrazioni durante uno scorrimento. Un passa-banda seleziona una fascia fra due limiti. Un segnale che tende a zero dopo il transitorio di un passa-alto non prova che il dito abbia lasciato l'oggetto.

*Adattare la scala.* Si amplifica quando pochi millivolt sfruttano soltanto una piccola parte dell'intervallo del convertitore. Si attenua se i picchi lo superano. Va considerato anche lo zero elettrico. Per esempio, un intervallo utile da 0,5 a 4,5 V centrato a 2,5 V ammette variazioni di ±2 V. Con ingresso differenziale di ±10 mV il massimo guadagno in modulo sarebbe $2/"0,010"=200$ se non ci fossero deriva, rumore o sovraelongazioni. Il progetto deve lasciare margine anche a questi contributi.

*Separare le impedenze.* Nella @fig-pontezin il generatore $e_s$ rappresenta l'uscita a vuoto dello stadio precedente. La tensione $V_"in"$ è quella effettivamente letta. La parentesi di p. 121 segnala il problema di un carico relativamente piccolo. La condizione di p. 120 per una buona lettura è $abs(Z_"in") >> abs(Z_"out")$, come in @carico. Con un carico piccolo rispetto alla sorgente, gran parte della tensione si perde prima dell'ingresso. Un inseguitore come quello della @fig-follower consente di separare i due stadi.

#grid(columns:(1.1fr,1fr),gutter:10pt,
 align(horizon)[#ill("pontezin", 100%, [Generatore reale e carico. Fonte 02-03, p. 121.]) <fig-pontezin>],
 align(horizon)[#ill("follower", 100%, [Retroazione diretta sull'ingresso invertente. Fonte 02-03, p. 122.]) <fig-follower>])

*Quanto vale la resistenza di uscita del ponte?* Consideriamo l'equivalente di Thévenin fra i punti $A$ e $B$ della @fig-nodi. Per calcolare la resistenza annulliamo il generatore ideale di tensione sostituendolo con un corto. I vertici superiore e inferiore diventano un unico nodo. Dal punto $A$ a quel nodo si vedono in parallelo $R_1,R_4$. Dal nodo comune a $B$ si vedono in parallelo $R_2,R_3$. I due paralleli sono in serie visti dalla diagonale. Per un ingresso differenziale puramente resistivo $R_L$ fra i due punti si trova
$ R_"th"=(R_1 R_4)/(R_1+R_4)+(R_2 R_3)/(R_2+R_3), quad
 V_L=E_0 R_L/(R_"th"+R_L) . $ <thevenin-ponte>
Con quattro resistenze da 120 Ω il risultato è $60+60=120$ Ω. Un ingresso da 1 kΩ conserva circa l'89,29% della tensione a vuoto. Per perdere al massimo lo 0,1% richiediamo $R_"th"/(R_"th"+R_L)<="0,001"$, cioè $R_L>=999 R_"th"=119880$ Ω. Questa stima vale per un carico flottante fra i nodi. Due impedenze verso massa vanno invece inserite nei rispettivi partitori.

=== L'amplificatore operazionale e l'inseguitore

Chiamiamo $v_+$ e $v_-$ i potenziali agli ingressi non invertente e invertente di un operazionale. Nel modello a guadagno in anello aperto $A_0$ l'uscita in regione lineare è $V_o=A_0(v_+-v_-)$. La corrente assorbita da ciascun ingresso è idealmente nulla. La piccola differenza di potenziale fra gli ingressi ha un'altra origine. Se la retroazione negativa è stabile e l'uscita resta finita nella regione lineare, $v_+-v_-=V_o/A_0$ diventa trascurabile per guadagno molto grande.

#pagebreak(weak:true)
Nell'inseguitore il collegamento diretto impone $v_-=V_o$ e il segnale impone $v_+=V_i$. Se l'uscita sale oltre il valore necessario, la differenza in ingresso diminuisce e l'azione dell'amplificatore contrasta l'aumento. Risolviamo l'equazione con guadagno finito prima di passare al limite ideale,
$ V_o=A_0(V_i-V_o), quad V_o/V_i=A_0/(1+A_0), quad 1-V_o/V_i=1/(1+A_0) . $ <inseguitore>

L'inseguitore (_buffer_) presenta alta impedenza alla sorgente e bassa impedenza al carico. La corrente per il carico proviene dalle alimentazioni dell'operazionale. Con 2 V su 100 Ω occorrono 20 mA. Se il dispositivo può erogarne soltanto 10, il modello lineare a guadagno unitario fallisce. Vanno controllati anche intervallo di modo comune degli ingressi, escursione d'uscita, banda e stabilità a guadagno unitario. Per isolare entrambi i nodi del ponte occorrono due ingressi ad alta impedenza.

=== Come si stabiliscono segno e guadagno

La p. 123 evidenzia l'adattamento di scala. Nella @fig-opamp seguiamo il segnale da sinistra a destra nei tre circuiti, controllando ogni volta quale ingresso riceve la retroazione. Le sigle dei resistori ora sono locali all'amplificatore.

#ill("opamp", 100%, [Invertente, non invertente e differenziale. Fonte 02-03, p. 124.]) <fig-opamp>

*Invertente.* Il morsetto positivo è a massa. Con retroazione negativa ideale anche $v_-$ vale zero. Si parla di massa virtuale perché il nodo è a potenziale nullo senza un collegamento diretto alla massa. La corrente entrante da $V_i$ è $(V_i-v_-)/R_1$, quella uscente verso $V_o$ è $(v_--V_o)/R_2$. Poiché l'operazionale non assorbe corrente, uguagliandole si ottiene $V_i/R_1=-V_o/R_2$. Con ingresso positivo l'uscita deve essere negativa per far scorrere quella corrente. La sorgente vede $R_1$ anche se l'impedenza del singolo morsetto dell'operazionale è infinita.

*Non invertente.* Il segnale raggiunge direttamente il morsetto positivo. Il partitore di retroazione dà $v_-=V_o R_1/(R_1+R_2)$. Imponendo $v_-=V_i$ e moltiplicando per $(R_1+R_2)/R_1$ si trova il secondo dei due guadagni,
$ G_"inv"=V_o/V_i=-R_2/R_1, quad G_"non inv"=V_o/V_i=1+R_2/R_1 . $ <opamp>
Con $R_1=10$ kΩ e $R_2=40$ kΩ i guadagni sono rispettivamente $-4$ e $+5$. Con resistenze positive il secondo non può attenuare. Per $V_i="0,2"$ V le due uscite ideali sono −0,8 V e 1 V. Un'alimentazione singola fra 0 V e una tensione positiva non permette la prima uscita negativa.

#nota("Titolo e schema delle pp. 125–128")[
Il titolo originale è “Inverting amplifier”. Nella @fig-maglieop la sorgente arriva al morsetto positivo, $R_1$ collega il morsetto negativo a massa e $R_2$ lo collega all'uscita. Il confronto con il disegno centrale di p. 124 e la derivazione di p. 128 identificano concordemente un *non invertente*. L'errore è nel titolo delle quattro pagine.
]

#ill("maglieop", 66%, [Percorsi di tensione per le due maglie. Fonte 02-03, p. 128.]) <fig-maglieop>

*Verifica seguendo le slide.* A p. 125 la prima maglia, in verde, dà $V_"in"-Delta V-V_1=0$. Qui $Delta V=v_+-v_-$ e $V_1$ è la tensione del nodo di retroazione rispetto a massa. Nel limite ideale $V_"in"=V_1$. La seconda maglia aggiunta in rosso a p. 126 dà $V_1+V_2=V_"out"$ con $V_2=V_"out"-V_1$. A p. 127 il nodo cerchiato in blu soddisfa $I_2=I_1+I_-$, con $I_2$ dall'uscita verso il nodo e $I_1$ dal nodo verso massa. Poiché $I_-=0$, resta $I_1=I_2$.

Dividendo la seconda maglia per $V_1!=0$ si ottiene $G=1+V_2/V_1=1+(R_2 I_2)/(R_1 I_1)=1+R_2/R_1$, come a p. 128. Per ingresso nullo il guadagno si intende come pendenza. Uguagliare i potenziali dei morsetti senza prima verificare la retroazione e l'assenza di saturazione non sarebbe giustificato.

=== Sottrarre due tensioni quasi uguali

Nel terzo circuito di @fig-opamp i simboli $V_1,V_2$ indicano ora i due segnali esterni. Il primo entra dal lato non invertente. Poniamo $p=R_2/R_1$ e $q=R_4/R_3$. Poiché il morsetto positivo non assorbe corrente, il suo partitore stabilisce $v_+=V_1 R_2/(R_1+R_2)=V_1 p/(1+p)$. Al morsetto negativo si ha $(V_2-v_-)/R_3=(v_--V_o)/R_4$. Moltiplicando per $R_4$ e isolando l'uscita troviamo $V_o=(1+q)v_--q V_2$. Sostituiamo il valore comune dei potenziali di ingresso,
$ V_o=((1+q)p)/(1+p) V_1-q V_2, quad
 p=q quad => quad V_o=q(V_1-V_2) . $ <differenziale>
La p. 124 impone $R_1=R_3$ e $R_2=R_4$. Questa scelta è sufficiente. La condizione necessaria nel modello ideale per respingere un ingresso identico sui due lati è l'uguaglianza dei rapporti. Infatti, ponendo $V_1=V_2$, rimane un coefficiente $((1+q)p-q(1+p))/(1+p)=(p-q)/(1+p)$.

*Approfondimento sul modo comune.* Definiamo $V_d=V_1-V_2$ e $V_c=(V_1+V_2)/2$. Somma e differenza permettono di riscrivere gli ingressi come $V_c+V_d/2$ e $V_c-V_d/2$. Indicando con $u=((1+q)p)/(1+p)$ il peso di $V_1$, raccogliamo i termini,
$ V_o=A_d V_d+A_c V_c, quad A_d=(u+q)/2, quad A_c=u-q=(p-q)/(1+p) . $ <modi>
Quando $A_c!=0$ il rapporto di reiezione del modo comune (_common-mode rejection ratio_, CMRR) è $abs(A_d/A_c)$, pari a $20 log_10 abs(A_d/A_c)$ in decibel. Qui stiamo isolando il contributo della rete resistiva. Anche un operazionale reale introduce un proprio limite.

*Quanto pesa un piccolo disaccordo?* Supponiamo $q=1$, $p="1,002"$. Si ottengono $A_c="0,002"/"2,002" approx "0,000999"$ e $A_d approx "1,00050"$. Il rapporto è circa 1001,5, ossia 60 dB. Con $V_c=5$ V si hanno quasi 5 mV indesiderati. Se $V_d=10$ mV il termine utile è circa 10,005 mV. Un disaccordo dello 0,2% fra i rapporti può produrre qui un errore vicino alla metà del segnale utile. Anche le resistenze di uscita delle sorgenti alterano i rapporti se partecipano ai due rami d'ingresso. Un ponte richiede perciò attenzione sia al carico sia alla reiezione.

=== Perché usare tre operazionali

Nella @fig-ina i due amplificatori di sinistra ricevono direttamente le due tensioni del ponte sui rispettivi morsetti non invertenti. Le etichette esterne $V^-$ e $V^+$ indicano il segno con cui ciascun segnale entrerà nella differenza finale. Il segnale in alto raggiunge lo stadio sottrattore dal lato invertente. Quello in basso lo raggiunge dal lato non invertente.

#ill("ina", 96%, [Amplificatore da strumentazione, stadio di ingresso e sottrattore. Fonte 02-03, p. 129.]) <fig-ina>

*Primo stadio.* Le retroazioni locali portano le estremità superiore e inferiore di $R_G$ rispettivamente ai potenziali $V^-$ e $V^+$. Orientiamo verso il basso la corrente $I_G=(V^--V^+)/R_G$. Poiché non entra corrente nei morsetti, dal nodo di uscita $V_1$ al nodo $V_2$ la stessa corrente attraversa $R_1$, $R_G$ e il secondo $R_1$. Con resistenze uguali nei due anelli,
$ V_1=V^-+R_1 I_G, quad V_2=V^+-R_1 I_G, quad
 V_1-V_2=(1+(2 R_1)/R_G)(V^--V^+) . $ <ina-primo>
Sommando le prime due espressioni si vede che il valore medio rimane invariato. Se gli ingressi sono uguali non scorre corrente in $R_G$ e ciascuna uscita segue il proprio ingresso. Se $R_G$ cresce senza limite si ottengono due inseguitori indipendenti. Diminuendo $R_G$ si amplifica la differenza, fino ai limiti di corrente e di escursione dei due operazionali.

*Secondo stadio.* La coppia di resistenze di ingresso è ora indicata con $R_2$ e quella di retroazione e riferimento con $R_3$. Con i rapporti accoppiati della figura, nella @differenziale il primo segnale è l'uscita inferiore $V_2$, il secondo quella superiore $V_1$. Invertiamo l'ordine della differenza di @ina-primo,
$ V_o=R_3/R_2 (V_2-V_1)
 =(1+(2 R_1)/R_G) R_3/R_2 (V^+-V^-) . $ <ina>

Il vantaggio è che si regola il guadagno mediante $R_G$ lasciando invariati i rapporti del sottrattore. Il segnale del ponte vede ingressi ad alta impedenza. È lo stadio di uscita a pilotare il carico a bassa impedenza di sorgente. Se il riferimento del resistore inferiore $R_3$ passa da massa a una tensione $V_"ref"$ ideale, il nodo positivo del sottrattore diventa $(R_3 V_2+R_2 V_"ref")/(R_2+R_3)$. Moltiplicando per $1+R_3/R_2$ e sottraendo $(R_3/R_2)V_1$ resta $V_"ref"+(R_3/R_2)(V_2-V_1)$.

*Controllo dei nodi interni.* Siano $V^-="2,495"$ V, $V^+="2,505"$ V, $R_1=10$ kΩ, $R_G=1$ kΩ e $R_3=R_2$. Risulta $I_G=-10$ µA, dunque la corrente reale sale. Le cadute sono di 0,100 V. Si trovano $V_1="2,395"$ V e $V_2="2,605"$ V. La differenza all'uscita riferita a massa è 0,210 V, esattamente 21 volte 10 mV. Con riferimento a 2,5 V l'uscita diventa 2,710 V. Per verificare l'assenza di saturazione bisogna controllare anche $V_1$ e $V_2$. Un modo comune eccessivo può portare fuori campo il primo stadio anche se l'uscita prevista dal solo guadagno differenziale è piccola.

Resta il problema evidenziato a p. 130. Il segnale amplificato può contenere componenti ad alta frequenza che si ripiegheranno nella banda utile. Occorre tradurre banda da conservare, attenuazione richiesta e frequenza di campionamento in un passa-basso realizzabile.

== Dalla specifica di Butterworth al circuito
#fonte("02-03_Force_Sensing_pp118-166.pdf · orig. 131–138 / loc. 14–21")

=== Quale parte dello spettro va protetta?

Il rumore di un sensore può modificare anche la forza effettivamente applicata. Nella @fig-rumore il processo produce $y(t)$ e il segnale di misura è $y_n (t)=y(t)+n(t)$. Il controllore reagisce allo scarto $r(t)-y_n (t)$. Anche quando $y(t)=r(t)$ rimane l'errore $-n(t)$. Se il controllore lo amplifica, il comando può far vibrare l'attuatore.

#ill("rumore", 82%, [Rumore additivo nella misura riportata in retroazione. Fonte 02-03, p. 131.]) <fig-rumore>

*Ricostruzione per un anello lineare.* Indichiamo con $C(s)$ e $P(s)$ le funzioni di trasferimento di controllore e processo, con $s$ variabile di Laplace. Con condizioni iniziali nulle poniamo $L=C P$ e chiamiamo $R,Y,N$ le trasformate di riferimento, uscita e rumore. Sostituendo l'errore nel comando si ottiene $Y=L(R-Y-N)$. Portando $L Y$ a sinistra e dividendo per $1+L$ si ricava
$ Y=L/(1+L) R-L/(1+L) N, quad Y_n=Y+N=L/(1+L) R+1/(1+L) N . $ <rumore-anello>
Alle frequenze in cui $abs(L) >> 1$ e l'anello è stabile, il rumore può apparire piccolo nella misura restituita e tuttavia indurre nell'uscita reale una variazione prossima a $-N$. Aggiungere un filtro nel ramo di misura cambia anche la fase dell'anello. Per questo il progetto del filtro e la dinamica del controllo vanno considerati insieme.

La @fig-alias mostra la seconda difficoltà. I triangoli sono centrati sui multipli di $omega_s$, come in @fig-repliche, ma ora si intersecano. La scala verticale $1/T$ è ancora quella del campionatore impulsivo. In prossimità delle intersezioni contributi di bande diverse finiscono sugli stessi dati.

#ill("alias", 78%, [Sovrapposizione delle copie spettrali. Fonte 02-03, p. 131.]) <fig-alias>

Un filtro antiripiegamento (_anti-aliasing_) deve attenuare le componenti pericolose prima del campionamento. Chiamiamo $omega_c$ l'estremo della banda utile, $omega_N$ la pulsazione di Nyquist e $omega_f$ la pulsazione di taglio del filtro. Il suggerimento di p. 131 di collocare il taglio a metà strada fra le prime due è un criterio preliminare. Fissare il taglio non determina ancora l'attenuazione alle frequenze indesiderate.

=== Modulo e modulo al quadrato

Il prototipo di Butterworth è un passa-basso tutto poli, con modulo unitario in continua. Poniamo $r=omega/omega_f$ e indichiamo con $n$ l'ordine intero positivo. Per un sistema a coefficienti reali il valore in $-j omega$ è il complesso coniugato del valore in $j omega$. Il prodotto dei due è dunque il quadrato del modulo.
$ abs(F_a (j omega))^2=F_a (j omega) F_a (-j omega)=1/(1+r^(2n)), quad
 abs(F_a (j omega))=1/sqrt(1+r^(2n)) . $ <butter>

#nota("Verifica delle pp. 131, 132 e 134")[
A p. 131 si legge $abs(F_B (j omega))=1/(1+(omega/omega_f)^(2n))$. Al taglio ciò darebbe un modulo di 1/2, ossia −6,02 dB. Il prodotto di p. 132 e il modulo esplicito di p. 134 per $n=2$ danno invece $1/sqrt(2)$, ossia −3,01 dB. Il membro destro di p. 131 è quello del *modulo quadrato*. Per il modulo si deve prendere la radice positiva.
]

Per $abs(r) << 1$, sviluppando $1/(1+r^(2n))$ il primo scostamento dall'unità è $-r^(2n)$. Tutte le derivate di ordine da 1 a $2n-1$ del modulo quadrato si annullano nell'origine. Questo è il significato della massima piattezza in continua. Per $r >> 1$ il modulo tende invece a $r^(-n)$. Su scala logaritmica la pendenza asintotica è di $-20n$ dB per decade. Raddoppiare l'ordine raddoppia la pendenza lontano dal taglio ma lascia invariato il guadagno al taglio.

*Approfondimento progettuale.* Definiamo l'attenuazione positiva $A(omega)=-20 log_10 abs(F_a (j omega))=10 log_10 (1+r^(2n))$ in dB. Imporre una perdita massima $A_p>0$ alla pulsazione $omega_p$ e un'attenuazione minima $A_b>A_p$ alla pulsazione $omega_b>omega_p>0$ dà due vincoli. Eleviamo 10 alla potenza $A/10$ e sottraiamo 1,
$ (omega_p/omega_f)^(2n) <= 10^(A_p/10)-1, quad
 (omega_b/omega_f)^(2n) >= 10^(A_b/10)-1 . $ <vincoli-butter>
Dividendo il secondo termine di sinistra per il primo otteniamo un limite inferiore per $(omega_b/omega_p)^(2n)$. Poiché il logaritmo del rapporto fra le pulsazioni è positivo possiamo isolare $n$ senza invertire il verso. Risolvendo poi i due vincoli per il taglio,
$ n >= (ln ((10^(A_b/10)-1)/(10^(A_p/10)-1)))/(2 ln (omega_b/omega_p)), quad
 omega_p/(10^(A_p/10)-1)^(1/(2n)) <= omega_f <= omega_b/(10^(A_b/10)-1)^(1/(2n)) . $ <ordine-butter>

*Esempio costruito.* Richiediamo al massimo 1 dB di perdita a 50 Hz e almeno 40 dB di attenuazione a 200 Hz. I rapporti fra frequenze sono gli stessi che fra pulsazioni. Il limite è $n>="3,809"$, dunque l'ordine minimo è 4. Con questo ordine il taglio può andare da circa 59,2 Hz a 63,25 Hz. Scegliendo 60 Hz si ottengono circa 0,91 dB a 50 Hz e 41,83 dB a 200 Hz. L'esempio impone specifiche proprie, diverse da quelle della scheda di acquisizione che studieremo fra poco.

=== Dal prodotto spettrale ai poli stabili

Per ricavare il denominatore facciamo il passaggio inverso da $s=j omega$ a $omega=s/j$. Nel prodotto di @butter ciò dà la relazione di p. 132. I poli del prodotto si trovano imponendo nullo il denominatore,
$ F_a (s) F_a (-s)=1/(1+(s/(j omega_f))^(2n)), quad
 (s/(j omega_f))^(2n)=-1=e^(j(pi+2 k pi)) . $ <prodotto-butter>
Le $2n$ radici distinte hanno modulo unitario nella variabile $s/(j omega_f)$ e argomento $(pi+2 k pi)/(2n)$. Moltiplicare per $j omega_f$ riporta il raggio a $omega_f$ e aggiunge $pi/2$ all'argomento. Otteniamo
$ s_k=omega_f e^(j theta_k), quad theta_k=pi/2+((2k+1)pi)/(2n)=((n+1+2k)pi)/(2n), quad k=0,...,2n-1 . $ <poli-butter>

I punti si susseguono con passo $pi/n$. Un polo $s_k=sigma_k+j omega_k$ contribuisce con un termine temporale proporzionale a $e^(sigma_k t)e^(j omega_k t)$. Per avere decadimento per $t>0$ scegliamo i soli poli con $sigma_k<0$, ossia $k=0,...,n-1$. Gli altri appartengono al fattore $F_a (-s)$. La scelta è quella del prototipo causale stabile tutto poli. Il modulo da solo non fissa un segno globale e non esclude fattori ulteriori di modulo unitario.

Nella @fig-poli l'asse orizzontale è la parte reale $sigma$, il verticale è la parte immaginaria $omega$. Il raggio indicato con $omega_0$ corrisponde alla pulsazione di scala, qui $omega_f$. Consideriamo i cerchi vuoti posti alle estremità dei raggi tratteggiati nel semipiano sinistro.

#ill("poli", 42%, [Costruzione angolare per il quarto ordine. Fonte 02-03, p. 132.]) <fig-poli>

Per $n=4$ la forma normalizzata di p. 132 è $s_k/omega_f=e^((j 5 pi)/8)e^((j k pi)/4)$. Si ottengono otto punti per $k=0,...,7$. I quattro stabili hanno angoli $5pi/8,7pi/8,9pi/8,11pi/8$. Le croci aggiuntive del grafico sono prive di legenda. Non le abbiamo usate come poli del prototipo. Le posizioni necessarie al calcolo seguono direttamente dalla formula.

=== Leggere e verificare la tabella dei polinomi

Poniamo $u=s/omega_f$, indicato con $s'$ nella @fig-polinomi. Ogni colonna $alpha_i$ è il coefficiente di $u^i$. Si sceglie la riga dell'ordine desiderato, si saltano le potenze superiori assenti e si procede da sinistra a destra fino al termine costante. Nella convenzione a guadagno statico positivo, $G(s)=1/(B_n (u))$ e $B_n (0)=1$.

#ill("polinomi", 88%, [Denominatori normalizzati di ordine da 1 a 8. Fonte 02-03, p. 131.]) <fig-polinomi>

*Ricostruzione dei coefficienti.* Per ottenere un polinomio reale moltiplichiamo i fattori di due poli coniugati. Il prodotto delle radici normalizzate è 1 e la somma è $2 cos theta$. Per un angolo nel semipiano sinistro il coseno è negativo. Scriviamo
$ (u-e^(j theta))(u-e^(-j theta))=u^2-2 cos(theta)u+1=u^2+2 xi u+1, quad xi=-cos theta . $ <coppia-butter>
Per ordine dispari resta anche il polo reale $-1$ con fattore $u+1$. Per esempio il terzo ordine ha una coppia con angoli $2pi/3$ e $4pi/3$. La moltiplicazione $(u+1)(u^2+u+1)$ dà $u^3+2u^2+2u+1$.

Al quarto ordine le coppie sono $5pi/8$ con $11pi/8$ e $7pi/8$ con $9pi/8$. Definiamo $a=-2 cos(5 pi/8) approx "0,765367"$ e $b=-2 cos(7 pi/8) approx "1,847759"$. Moltiplicando,
$ B_4 (u)=(u^2+a u+1)(u^2+b u+1)=u^4+(a+b)u^3+(2+a b)u^2+(a+b)u+1 . $ <quarto-butter>
Si ritrovano 2,613 e 3,414 nella tabella. La simmetria dei coefficienti segue dal fatto che ogni fattore ha coefficienti simmetrici. Per tornare alla frequenza fisica si sostituisce $u=s/omega_f$ in tutte le potenze. Usare $s$ in rad/s senza la normalizzazione progettarebbe di fatto un filtro con pulsazione di scala di 1 rad/s.

#nota("Precisione dei coefficienti")[
Nella riga di ordine 7 la tabella riporta 14,60 per $alpha_4$ e $alpha_3$. Moltiplicando i fattori dei poli stabili senza arrotondamenti intermedi si trova circa 14,591794, cioè 14,59 a due decimali. Per un calcolo accurato conviene partire dagli angoli. I due valori della tabella originale restano visibili per il confronto.
]

=== Confrontare modulo, fase e gradino

Nella @fig-ordini i due grafici a sinistra usano la stessa ascissa logaritmica, la pulsazione divisa per quella di taglio. A destra l'ascissa è il tempo adimensionale $omega_n t$. La scala temporale dipende quindi dalla pulsazione naturale scelta per la normalizzazione. Confrontiamo i prototipi a parità di scala.

#ill("ordini", 100%, [Modulo e fase per gli ordini 1–4, gradino unitario per gli ordini 1–8. Fonte 02-03, p. 133.]) <fig-ordini>

*Modulo.* In alto a sinistra l'ordinata è $20 log_10 abs(F_a)$ in dB. A sinistra di 1 la curva di ordine maggiore rimane più prossima a 0 dB. Tutte passano per circa −3 dB in corrispondenza di 1. A dieci volte il taglio la curva di ordine 1 è vicina a −20 dB e quella di ordine 4 raggiunge circa −80 dB. Con il quarto ordine il rapporto di ampiezze è circa $10^(-4)$, non $10^(-8)$, che sarebbe il rapporto tra i moduli quadrati.

*Fase.* In basso a sinistra l'ordinata è in gradi, senza riportare ogni curva nell'intervallo di ampiezza 360°. Ogni fattore del primo ordine tende a introdurre −90° e ogni coppia −180° per pulsazioni elevate. Per vedere cosa avviene al taglio sostituiamo $u=j$ in @coppia-butter. Il denominatore diventa $2 j xi$, per cui l'inverso ha fase −90°. L'eventuale fattore $1/(1+j)$ aggiunge −45°. Al taglio la fase complessiva è dunque $-45 degree dot n$ per il prototipo positivo. Un filtro di quarto ordine arriva a −180° già al taglio. In retroazione conta la fase alla frequenza di attraversamento dell'intero anello.

*Gradino.* A destra il valore finale è 1. Il primo ordine sale monotonamente. Aumentando l'ordine si osservano un avvio più lento, un massimo sopra il valore di regime e oscillazioni che si smorzano. Una curva più piatta in frequenza non implica quindi una misura più fedele del picco di una forza applicata bruscamente. Il massimo letto dal sistema può dipendere dal filtro.

*Controllo sul secondo ordine.* Per i poli ad angoli $3pi/4$ e $5pi/4$ si trova $xi=1/sqrt(2)$. Con guadagno statico positivo, moltiplichiamo il filtro per $1/s$, trasformata del gradino unitario. Ponendo $a=omega_f/sqrt(2)$, il denominatore quadratico è $(s+a)^2+a^2$. Separando il termine $1/s$ resta da sottrarre $(s+2a)/((s+a)^2+a^2)$. I due addendi $s+a$ e $a$ del numeratore corrispondono al coseno e al seno smorzati,
$ y(t)=1-e^(-a t)(cos(a t)+sin(a t)), quad
 (dif y)/(dif t)=2a e^(-a t) sin(a t), quad t>=0 . $ <gradino-butter>
La derivata cambia segno da positivo a negativo per la prima volta a $a t=pi$. Il massimo vale $1+e^(-pi) approx "1,0432"$, quindi la sovraelongazione è circa 4,32%. L'istante del massimo soddisfa $omega_f t=sqrt(2) pi approx "4,44"$, coerente con la seconda curva. Questo calcolo usa lo stesso segno del gradino nel grafico. La sezione attiva seguente inverte il segnale.

=== Dal circuito alla funzione di trasferimento

Nella @fig-butter distinguiamo il nodo $v_x$ dal morsetto $v_-$. Soltanto quest'ultimo è a massa virtuale. Da $v_x$ partono tre resistori uguali, verso l'ingresso, l'uscita e il morsetto invertente, oltre al condensatore $C_1$ verso massa. Il condensatore $C_2$ collega direttamente il morsetto invertente all'uscita.

#ill("butter", 77%, [Sezione attiva invertente con tre resistenze uguali. Fonte 02-03, p. 134.]) <fig-butter>

Assumiamo operazionale ideale, retroazione stabile in zona lineare e condensatori inizialmente scarichi. Trasformando $i=C (dif v)/(dif t)$, la corrente che entra nel condensatore dal primo terminale è $s C$ volte la differenza di potenziale fra primo e secondo terminale. Tutte le correnti ai nodi seguenti sono orientate verso l'esterno.

*Nodo cerchiato in rosa a p. 135.* Dato che $i_-=0$, i soli percorsi sono il resistore verso $v_x$ e il condensatore verso $V_o$. Sostituiamo $v_-=v_+=0$ dopo aver scritto la somma,
$ (v_- -v_x)/R+s C_2(v_- -V_o)=0
 quad => quad -v_x/R-s C_2 V_o=0 quad => quad v_x=-s R C_2 V_o . $ <nodo-invertente>
La forma inversa $V_o=-v_x/(s R C_2)$ richiede $s!=0$. Per verificare la risposta in continua useremo la forma senza divisione per $s$.

*Nodo cerchiato in verde a p. 136.* Ora scriviamo le tre correnti resistive e quella del condensatore verso massa. Moltiplicando per $R$ e sostituendo $v_-=0$,
$ (v_x-V_i)/R+(v_x-V_o)/R+(v_x-v_-)/R+s C_1 v_x=0
 quad => quad (3+s R C_1)v_x=V_i+V_o . $ <nodo-vx>
Il 3 deriva dai tre termini $v_x/R$. Se si ponesse a zero anche $v_x$ prima di risolvere, si perderebbe proprio la dinamica introdotta dalle capacità.

*Eliminazione di p. 137.* Sostituiamo @nodo-invertente in @nodo-vx. Si ottiene $-(3+s R C_1)s R C_2 V_o=V_i+V_o$. Sviluppiamo, sottraiamo $V_o$ e raccogliamo a sinistra. Il coefficiente di $V_o$ è $-(1+3s R C_2+s^2 R^2 C_1 C_2)$. Il rapporto delle trasformate è quindi
$ G_f (s)=V_o/V_i=(-1)/(1+3s R C_2+s^2 R^2 C_1 C_2)
 =(-omega_f^2)/(s^2+2 xi omega_f s+omega_f^2) . $ <sezione>
Ogni prodotto $R C_i$ è un tempo. Il denominatore della prima forma è adimensionale. Nella seconda numeratore e denominatore hanno entrambi dimensioni di una pulsazione al quadrato.

In continua i condensatori sono aperti. Da @nodo-invertente segue $v_x=0$ e da @nodo-vx segue $V_o=-V_i$. Anche a p. 134 entrambe le funzioni $G_f$ e $G_B$ hanno il segno meno al numeratore. Il modulo è lo stesso del prototipo positivo. La fase differisce di 180° a meno di giri completi. Due sezioni invertenti in cascata restituiscono segno statico positivo.

=== Scegliere resistenze e capacità

Dividiamo il denominatore della seconda forma di @sezione per $omega_f^2$. Il coefficiente di $s$ diventa $(2 xi)/omega_f$ e quello di $s^2$ diventa $1/omega_f^2$. Eguagliando i coefficienti delle due forme si trovano $3 R C_2=(2 xi)/omega_f$ e $R^2 C_1 C_2=1/omega_f^2$. Introduciamo la capacità di scala $C=1/(R omega_f)$, che in generale non coincide con nessuno dei due componenti. Si ottengono $3 C_2=2 xi C$ e $C_1 C_2=C^2$. Risolviamo prima per $C_2$ e poi per $C_1$,
$ omega_f=1/(R C), quad C_2=(2 xi)/3 C, quad C_1=(3 C)/(2 xi),
 quad Q=1/(2 xi) . $ <dimensiona-butter>
Il fattore di qualità $Q$ nasce scrivendo il termine lineare del denominatore come $(omega_f/Q)s$. A prodotto delle capacità costante, ridurre $C_2$ riduce lo smorzamento e aumenta $Q$ senza spostare la pulsazione naturale ideale.

Per il secondo ordine Butterworth la @coppia-butter dà $2 xi=sqrt(2)$. Quindi $xi=Q=1/sqrt(2) approx "0,7071"$. La coincidenza numerica fra $xi$ e $Q$ è particolare di questo valore. Le pp. 134 e 138 danno $C_1=(3/sqrt(2))C approx "2,121" C$ e $C_2=(sqrt(2)/3)C approx "0,4714" C$.

*Verifica del modulo.* Con $s=j omega$ il denominatore normalizzato è $1-r^2+j sqrt(2)r$. Il suo modulo quadrato è $(1-r^2)^2+2 r^2=1+r^4$. Si ritrovano il modulo $1/sqrt(1+r^4)$ di p. 134 e il valore $1/sqrt(2)$ al taglio. L'annullamento del termine in $r^2$ spiega perché la scelta dello smorzamento sia decisiva.

*Esempio costruito.* Per una sezione Butterworth del secondo ordine a 100 Hz scegliamo $C=100$ nF. Da $omega_f=2 pi dot 100$ rad/s segue $R=1/(2 pi dot 100 dot 100 dot 10^(-9))$ Ω, cioè circa 15,915 kΩ per ciascun resistore. Servono $C_1 approx "212,13"$ nF e $C_2 approx "47,14"$ nF. Il prodotto vale circa 10 000 nF², come richiesto. Con componenti arrotondati si possono ricalcolare $omega_f=1/(R sqrt(C_1 C_2))$ e $xi=(3 C_2)/(2 sqrt(C_1 C_2))$ per quantificare lo scostamento.

#nota("Perché non duplicare la stessa sezione?")[
Due sezioni identiche del secondo ordine Butterworth danno al taglio un modulo complessivo di $1/2$. Un quarto ordine Butterworth deve dare $1/sqrt(2)$. La fattorizzazione di @quarto-butter richiede quindi due smorzamenti differenti. Nella catena di misura seguente riconosceremo proprio queste due sezioni.
]

#pagebreak(weak:true)

== Una catena per segnali di pochi millivolt
#fonte("02-03_Force_Sensing_pp118-166.pdf · orig. 139–158 / loc. 22–41")

=== Percorso del segnale e percorso del riferimento

Nella @fig-catena leggiamo prima la linea superiore. Dal ponte si passa alla protezione dalle interferenze elettromagnetiche (EMI), all'amplificatore da strumentazione, al filtro di Butterworth e alla rete differenziale di ingresso del convertitore. L'ADS1220 consegna il dato al controllore tramite l'interfaccia seriale SPI. La linea tratteggiata inferiore distribuisce una tensione comune all'eccitazione del ponte e al riferimento del convertitore. Seguire solo la linea superiore impedirebbe di capire da che cosa dipende il codice finale.

#ill("catena", 100%, [Ponte, condizionamento e conversione. Fonte 02-03, p. 140. I riquadri evidenziati nelle pagine successive individuano gli stadi studiati.]) <fig-catena>

La p. 141 specifica la sensibilità del ponte al fondo scala. Usiamo $V_"exc"$ per l'eccitazione applicata e $V_("out,FS")$ per il modulo dell'uscita differenziale al fondo scala dopo l'azzeramento. Il rapporto $s_B$ fra tensioni entrambe in volt è adimensionale. Indichiamo con $S_B$ il valore numerico dello stesso rapporto espresso in mV/V. Con questa distinzione le espressioni delle pp. 141 e 149 coincidono,
$ s_B=V_("out,FS")/V_"exc", quad S_B=10^3 s_B, quad V_("out,FS")=10^(-3) S_B V_"exc" . $ <sens-ponte>

Con 2 mV/V e 5 V di eccitazione troviamo $s_B="0,002"$ e un segnale di 10 mV a fondo scala. Il diagramma assume una misura bipolare da −10 a +10 mV. Non sono 10 mV per newton. Per una misura di forza lineare e simmetrica con fondo scala positivo $F_"FS"$, la pendenza in V/N è $s_B V_"exc"/F_"FS"$. Senza la portata o una calibrazione indipendente non si ricava un valore in newton. Il tubo di @tubo aveva 10 mV a 10 V e quindi un rapporto diverso.

=== Perché alimentare il ponte con un riferimento seguito da un buffer

La p. 142 evidenzia il ramo comune. Nella @fig-ref5050 distinguiamo tre nodi. A sinistra è indicata l'alimentazione da 7 a 12 V. Al centro il riferimento di precisione produce nominalmente 5,000 V. A destra l'inseguitore OPA197 riproduce questa tensione e fornisce la corrente richiesta. Il titolo delle pp. 143–147 riporta “REF 550”. Usiamo la sigla REF5050 che compare nel blocco, nella descrizione del componente e nello schema generale.

#ill("ref5050", 79%, [Riferimento di precisione e inseguitore. Fonte 02-03, p. 143. Il ramo superiore va al ponte, quello inferiore al riferimento ADC.]) <fig-ref5050>

La corrente del ponte può essere considerevole rispetto a quella assorbita dall'ingresso del buffer. Per valutare l'ordine di grandezza assumiamo, come esempio, quattro resistenze uguali da 120 Ω. La @eccitazione-cavi dà una resistenza equivalente di 120 Ω. Senza cadute sui cavi, a 5 V la corrente totale è $5/120$ A, circa 41,7 mA. Ogni griglia ha ai capi 2,5 V e dissipa $"2,5"^2/120$ W, circa 52 mW. La potenza dissipata può riscaldare le griglie. Non è lecito assegnare questa resistenza al ponte di p. 140 a partire dalla sola specifica di 2 mV/V.

Per @inseguitore il riferimento deve pilotare principalmente l'ingresso dell'OPA197. È l'uscita del buffer che deve sostenere il carico. La dicitura superiore troncata nel disegno individua l'eccitazione del ponte, come conferma p. 147. La p. 146 segnala che alimentarlo esattamente a 5 V richiederebbe 5 V di uscita sul limite positivo di alimentazione anche sotto corrente. La tensione disponibile sotto carico e la corrente ammissibile sono verifiche di progetto distinte. La figura specifica l'ingresso del riferimento e non documenta tutte le alimentazioni degli operazionali.

=== I due condensatori del riferimento

A p. 144 è cerchiato il condensatore da 1 µF a monte. Partendo da $i=C (dif v)/(dif t)$ in regime sinusoidale, la derivazione temporale equivale a moltiplicare il fasore per $j 2 pi f$. Dividendo il fasore della tensione per quello della corrente otteniamo per $f>0$
$ Z_C=1/(j 2 pi f C), quad abs(Z_C)=1/(2 pi f C), quad
 abs(Z_C (100 " kHz"))/abs(Z_C (1 " kHz"))=1/100 . $ <disaccoppiamento>
Con $C=10^(-6)$ F si passa da circa 159 Ω a 1 kHz a 1,59 Ω a 100 kHz. Il condensatore offre un percorso locale a bassa impedenza alle componenti veloci. L'attenuazione della tensione dipende anche dall'impedenza che precede il nodo. Un condensatore da solo in parallelo a un generatore ideale di tensione non può modificarne la tensione imposta.

A p. 145 è cerchiato il condensatore da 10 µF all'uscita del REF5050, prima dell'inseguitore. Il riferimento reale è descritto come 5,000 V più una piccola perturbazione. A parità di frequenza la capacità dieci volte maggiore presenta un modulo d'impedenza dieci volte minore. Durante un transitorio può anche cedere carica. Se per un breve intervallo fornisse da sola una corrente costante $I$, il calo di tensione in modulo sarebbe $(I Delta t)/C$, integrando la legge del condensatore. È una stima locale. Il ramo che porta la corrente del ponte si trova dopo il buffer.

#pagebreak(weak:true)
=== Che cosa si cancella nella misura raziometrica

Fissiamo il carico e chiamiamo $s(F)$ il rapporto con segno fra uscita del ponte e tensione di eccitazione. Consideriamo variazioni lente, così che i due percorsi abbiano il tempo di assestarsi. Se il guadagno della catena è $G$ e l'offset di centraggio viene sottratto, l'ingresso è $V_d=G s(F) V_"exc"$. A meno del fattore che dipende dal numero di bit, il codice ideale non saturo di p. 147 è proporzionale al rapporto
$ V_d/V_"ref"=G s(F) V_"exc"/V_"ref"=G s(F) quad "per" quad V_"exc"=V_"ref"!=0 . $ <raziometrico>
Con $s(F)="0,002"$, se 5 V diventano 4,95 V, il segnale prima del guadagno scende da 10 a 9,90 mV. Dividendo entrambi i segnali per le rispettive eccitazioni si ritrova 0,002. Se il convertitore continua invece a usare 5 V, il secondo rapporto è 0,00198 e resta un errore dell'1%.

Una caduta fra uscita del buffer e ponte come in @eccitazione-cavi, un offset residuo additivo o risposte dinamiche diverse nei due percorsi limitano la cancellazione. Con un residuo additivo $e$ compare infatti anche $e/V_"ref"$. La tensione di riferimento di 5 V del convertitore va distinta dai 2,5 V usati per centrare l'uscita dell'amplificatore.

=== Dal ponte al filtro contro le interferenze

La p. 148 mette in evidenza i primi due blocchi. Nella @fig-filtroingresso il nodo sinistro del ponte è marcato VBR+ e quello destro VBR−. I resistori inferiori sono ora $R_3$ a sinistra e $R_4$ a destra. Sottraendo i potenziali nel verso dichiarato dalle etichette si ottiene
$ V_"BR"=V_"BR+"-V_"BR−"=V_"exc" (R_3/(R_1+R_3)-R_4/(R_2+R_4)) . $ <segno-br>
In questa convenzione aumentare soltanto $R_1$ fa diminuire l'uscita. Il controllo è immediato osservando il primo partitore. Non si può trascrivere la @ponte senza cambiare indici e polarità.

#ill("filtroingresso", 74%, [Ponte e filtro EMI nella rappresentazione originale. Fonte 02-03, p. 149. Per le connessioni si veda la verifica seguente.]) <fig-filtroingresso>

#nota("Ambiguità del disegno alle pp. 149–152")[
La linea da VBR− raggiunge graficamente il ramo etichettato IN+, mentre l'inizio del ramo inferiore è libero. Anche le connessioni a massa delle capacità laterali sono poco distinguibili. Per il verso adottiamo VBR+ verso IN+ e VBR− verso IN−, come a p. 154. Per la rete usiamo i due rami simmetrici descritti dalle formule delle pp. 151–152. È una ricostruzione funzionale. Invertendo i due segnali cambierebbe la polarità del dato.
]


La @fig-rete-simmetrica esplicita il circuito usato per i calcoli. La linea superiore parte da VBR+ e raggiunge IN+. La linea inferiore collega VBR− a IN−. Il punto comune ai due condensatori laterali è a massa.

Le due linee trasportano sia il piccolo segnale differenziale sia disturbi. Un doppino intrecciato riduce l'area efficace delle spire formate dai conduttori e favorisce l'esposizione simile dei due fili ai campi esterni. Lo schermo aiuta a limitare l'accoppiamento elettrico. La p. 150 distingue il disturbo comune, che si presenta uguale sui due ingressi, da quello differenziale, che si aggiunge direttamente alla tensione da leggere. Un sottrattore ideale elimina il primo. Se il secondo cade in banda, il sottrattore lo amplifica insieme al segnale utile.

=== Due tagli della stessa rete simmetrica

#figure(
 block(width:395pt,height:119pt)[
  #set text(size:10pt,fill:blu)
  #let wire(x,y,dx,dy) = place(top+left,dx:x*1pt,dy:y*1pt,line(end:(dx*1pt,dy*1pt),stroke:0.9pt+blu))
  #let node(x,y) = place(top+left,dx:(x - 2)*1pt,dy:(y - 2)*1pt,circle(radius:2pt,fill:verde))
  #let tag(x,y,t) = place(top+left,dx:x*1pt,dy:y*1pt,t)
  #let cap(x,y) = {
    wire(x,y,0,13)
    wire(x - 9,y + 13,18,0)
    wire(x - 9,y + 18,18,0)
    wire(x,y + 18,0,13)
  }
  #for y in (22,96) {
    wire(44,y,34,0)
    tag(78,y - 5,rect(width:36pt,height:10pt,stroke:.9pt+blu,fill:chiaro))
    tag(93,y - 18,[$R$])
    wire(114,y,309 - 114,0)
    node(161,y)
    node(228,y)
  }
  #tag(6,18,[$u_1$ (+)])
  #tag(6,92,[$u_2$ (−)])
  #tag(314,18,[$v_1$ (+)])
  #tag(314,92,[$v_2$ (−)])
  #wire(161,22,0,21)
  #cap(161,43)
  #wire(161,74,0,22)
  #tag(130,55,[$C_D$])
  #cap(228,22)
  #wire(228,53,0,12)
  #cap(228,65)
  #wire(228,59,57,0)
  #node(228,59)
  #tag(244,34,[$C_"CM"$])
  #tag(244,76,[$C_"CM"$])
  #tag(290,55,[0 V])
 ],kind:image,caption:[Ricostruzione didattica dalle equazioni delle pp. 151–152 di 02-03. I due condensatori laterali terminano sullo stesso riferimento a 0 V.]) <fig-rete-simmetrica>

Per evitare ambiguità chiamiamo $R$ la resistenza *di ciascun ramo*, qui 100 Ω. A valle di ciascuna resistenza assumiamo un condensatore $C_"CM"=1$ nF verso massa. Fra i due nodi d'uscita si trova $C_D=10$ nF. Supponiamo ingressi dell'amplificatore a impedenza infinita e sorgenti ideali. Indichiamo con $u_1,u_2$ le tensioni prima delle resistenze e con $v_1,v_2$ quelle dopo le resistenze.

*Ricostruzione nodale.* Con condizioni iniziali nulle, la corrente in arrivo su ciascun nodo alimenta il suo condensatore verso massa e quello fra i due fili. Le due correnti nel condensatore trasversale sono opposte,
$ (u_1-v_1)/R=s C_"CM" v_1+s C_D (v_1-v_2), quad
 (u_2-v_2)/R=s C_"CM" v_2+s C_D (v_2-v_1) . $ <nodi-emi>
Sottraiamo le equazioni. Ponendo $u_d=u_1-u_2$ e $v_d=v_1-v_2$ resta $(u_d-v_d)/R=s(C_"CM"+2 C_D)v_d$. Sommiamole invece e dividiamo per due. Con $u_c=(u_1+u_2)/2$ e $v_c=(v_1+v_2)/2$ resta $(u_c-v_c)/R=s C_"CM" v_c$. Isolando le uscite troviamo due passa-basso del primo ordine,
$ v_d/u_d=1/(1+s R(2 C_D+C_"CM")), quad
 v_c/u_c=1/(1+s R C_"CM") . $ <modi-emi>
Il taglio di ciascuno si ottiene imponendo che il modulo del termine in $j omega$ al denominatore sia 1. Convertendo la pulsazione in hertz,
$ f_D=1/(2 pi R(2 C_D+C_"CM")) approx "75,8" " kHz", quad
 f_"CM"=1/(2 pi R C_"CM") approx "1,59" " MHz" . $ <emi>

*Controllo della p. 151.* Visti fra i due fili in modo puramente differenziale, i due condensatori uguali verso massa compaiono in serie. La capacità equivalente è $C_"CM"^2/(2 C_"CM")=C_"CM"/2$. In parallelo con $C_D$ dà 10,5 nF. La resistenza attraverso cui si caricano è $2R=200$ Ω. La costante di tempo è quindi $200 dot "10,5"$ ns, ossia 2,1 µs. La slide scrive $R=200$ Ω e poi usa $1/(2 pi R(2 C_D+C_"CM"))$. In questa seconda scrittura $R$ deve valere 100 Ω per ritrovare 75,8 kHz. Inserire 200 Ω anche qui conterebbe due volte il raddoppio e darebbe circa 37,9 kHz.

*Controllo della p. 152.* Per tensioni uguali $v_1=v_2$ il condensatore trasversale non scambia corrente. Ogni ramo presenta 100 Ω e 1 nF, cioè una costante di tempo di 100 ns. Questo spiega il taglio molto più alto per il modo comune. Se i due rami non sono uguali, un disturbo comune produce due uscite diverse e si converte in disturbo differenziale prima dell'amplificatore.

*Limite del calcolo.* Con un ponte simmetrico da 120 Ω ed eccitazione ideale, ciascun punto medio avrebbe 60 Ω di resistenza equivalente verso la sorgente annullata. Sommando questi 60 Ω ai 100 Ω di ogni ramo, i due tagli scenderebbero a circa 47,4 kHz e 995 kHz. È un esempio di carico dipendente dalla frequenza, non una specifica del ponte della slide. In entrambi i casi i tagli sono troppo alti per delimitare una banda utile di 50 Hz.

=== Amplificare intorno a 2,5 V

La p. 153 seleziona il terzo blocco. Nella @fig-ina333 gli ingressi VBR+ e VBR− sono distinti dai terminali per il resistore di guadagno $R_G$. Il riferimento REF a 2,5 V determina il livello di uscita a differenza nulla. Il disegno riporta 5 V e massa.

#ill("ina333", 80%, [Guadagno e centraggio del segnale dell'INA333. Fonte 02-03, p. 154.]) <fig-ina333>

Ricolleghiamoci ai due stadi di @ina. Nella parametrizzazione della lezione $2 R_1=100$ kΩ e $R_3/R_2=1$. Il guadagno è quindi fissato dal primo stadio. Usiamo $R_G="1,15"$ kΩ. In banda, trascurando la piccola attenuazione della rete EMI, la differenza di ingresso è quella di @segno-br. Per il riferimento traslato della seconda sezione si trova
$ G=1+(100 " kΩ")/("1,15" " kΩ") approx "87,9565", quad V_"INA"="2,5" " V"+G V_"BR" . $ <guadagno-ina>

All'estremo positivo si aggiungono 0,879565 V. All'estremo negativo si sottrae la stessa quantità. L'intervallo teorico è quindi da circa 1,6204 a 3,3796 V. Il valore 88 sul diagramma è arrotondato. Il guadagno moltiplica la differenza, mentre i 2,5 V vengono sommati dopo l'amplificazione. Moltiplicare anche i 2,5 V per 88 farebbe prevedere una saturazione inesistente nel modello.

Se la differenza è nulla ma entrambi gli ingressi sono a 2,5 V, il primo stadio segue il loro livello comune e quello successivo dà 2,5 V grazie a REF. Il valore medio dei due segnali esterni, il potenziale applicato al terminale REF e il riferimento di conversione sono tre quantità concettualmente distinte. La compatibilità con i limiti reali del componente sotto carico non si dimostra con i soli guadagni ideali.

=== Perché il quarto ordine deve avere due sezioni diverse

La p. 155 indica un taglio di 100 Hz e ordine quattro. La p. 156 riprende la topologia della @fig-butter con i valori del secondo ordine preso isolatamente. Per passare alla cascata della @fig-cascata occorre conservare la topologia e ricalcolare i parametri. La @fig-poli4 spiega da dove provengono i due valori di smorzamento.

#ill("cascata", 81%, [Parametri delle due sezioni in cascata. Fonte 02-03, p. 157. Disegno funzionale con collegamenti incompleti.]) <fig-cascata>

#nota("Come leggere la p. 157")[
Nel disegno le punte degli operazionali non risultano collegate alla linea di uscita. Anche la chiusura della retroazione capacitiva è incompleta. Le equazioni delle pp. 134–138 e il circuito a p. 156 consentono di ricostruire il collegamento. In ciascuna sezione l'uscita deve essere il nodo comune alla punta dell'operazionale, al resistore superiore di ritorno e al terminale esterno di $C_2$. L'uscita della prima sezione pilota l'ingresso della seconda.
]

#ill("poli4", 55%, [Coppie coniugate e coefficienti normalizzati evidenziati a p. 158 di 02-03. La slide cita Bonivento, Melchiorri e Zanasi, _Sistemi di Controllo Digitale_.]) <fig-poli4>

Nella @fig-poli4 i cerchi azzurri individuano i poli più a sinistra. Dalla @coppia-butter i loro fattori hanno termine lineare $-2 cos(7 pi/8) approx "1,8478"$. I cerchi verdi, vicini all'asse immaginario, danno $-2 cos(5 pi/8) approx "0,7654"$. La p. 158 scrive $s^2+(1/Q)s+1$. Qui $s$ è normalizzata. Torniamo alla notazione $u=s/omega_f$ per distinguere la variabile fisica da quella adimensionale.

Le due funzioni hanno segno statico negativo per @sezione. Il loro prodotto ha guadagno statico positivo. Definiamo $d_i=1/Q_i=2 xi_i$ per $i=1,2$. Con $omega_f=2 pi dot 100$ rad/s si ha
$ H_i (s)=(-1)/(u^2+d_i u+1), quad
 H(s)=H_1 (s) H_2 (s)=1/((u^2+d_1 u+1)(u^2+d_2 u+1)) . $ <cascata>
Il prodotto restituisce il polinomio di @quarto-butter. Alla pulsazione naturale comune, $u=j$ e il modulo di ciascuna vale $1/d_i=Q_i$. Il prodotto dei due fattori di qualità deve valere $1/sqrt(2)$. Ciascuna sezione, presa da sola, ha in generale il punto a −3 dB a una frequenza diversa dai 100 Hz del filtro complessivo.

*Dimensionamento costruito.* Manteniamo il valore di scala $C=100$ nF dell'esempio precedente e usiamo in ogni posizione $R=1/(omega_f C) approx "15,915"$ kΩ. Dalla @dimensiona-butter segue $C_(1,i)=(3 C)/d_i$ per la capacità a massa e $C_(2,i)=(d_i C)/3$ per la retroazione. La @tab-cascata usa gli angoli esatti prima degli arrotondamenti.

#figure(table(columns:(1.25fr,1fr,1fr,1fr,1.3fr,1.3fr),
 table.header([Sezione],[$d_i$],[$xi_i$],[$Q_i$],[$C_(1,i)$],[ $C_(2,i)$]),
 [1, azzurro],[1,84776],[0,92388],[0,54120],[162,36 nF],[61,59 nF],
 [2, verde],[0,76537],[0,38268],[1,30656],[391,97 nF],[25,51 nF]),
 caption:[Componenti ideali per il quarto ordine a 100 Hz. Calcolo dai poli di p. 158 con la topologia di p. 156.]) <tab-cascata>

La p. 157 riporta rispettivamente $Q_1="0,5412"$, $xi_1="0,9239"$ e $Q_2="1,3065"$, $xi_2="0,3827"$. Il valore di $Q_2$ dipende dall'approssimazione usata per lo smorzamento. Con $1/(2 dot "0,3827")$ si ottiene circa 1,3065. Il prodotto delle capacità di ogni riga è pari a $C^2$ prima dell'arrotondamento.

Le due sezioni ideali possono essere scambiate senza modificare il prodotto. Il segnale intermedio cambia. A 100 Hz la prima lo riduce a circa il 54% e la seconda amplifica quanto riceve di un fattore 1,307. Invertendo l'ordine si avrebbe l'amplificazione già nel nodo intermedio, con un diverso margine alla saturazione.

=== Controllare banda, fase e livello continuo

Con frequenza dei dati di 2 kHz il limite di Nyquist dei dati è 1 kHz. La p. 157 indica $50 " Hz" << 100 " Hz" << 1000 " Hz"$. Il primo rapporto è solo 2. Per valutare la separazione conviene calcolare il modulo, senza assumere trascurabili tutti gli effetti a 50 Hz. La collocazione a 100 Hz rispetta l'ordine delle tre frequenze. Non coincide con la media aritmetica di 525 Hz suggerita come prima indicazione a p. 131.

Per $f=50$ Hz, $r="0,5"$ e @butter dà $1/sqrt(1+"0,5"^8) approx "0,99805"$. La perdita è circa 0,0169 dB. A 1 kHz il rapporto vale 10 e il modulo è circa $10^(-4)$, cioè −80 dB. Sono valori del solo filtro analogico ideale. Il ruolo della frequenza interna del convertitore va considerato separatamente.

*Controllo di fase.* Per $r<1$, la parte reale del denominatore di ciascuna sezione è positiva. Le due inversioni si compensano. La fase del prodotto, continua a partire da zero, è quindi $-arctan((d_1 r)/(1-r^2))-arctan((d_2 r)/(1-r^2))$. A 50 Hz si ottengono circa −50,93° e −27,03°, per un totale di −77,96°. Un segnale quasi invariato in ampiezza può arrivare sensibilmente sfasato. Per la sola sinusoide a 50 Hz il ritardo equivalente è circa $"77,96"/(360 dot 50)$ s, cioè 4,33 ms. Non è un ritardo costante valido a tutte le frequenze.

*Controllo del livello di lavoro.* Il circuito a massa di p. 156, alimentato con 2,5 V in continua, richiederebbe −2,5 V all'uscita della prima sezione. La cascata ideale restituisce +2,5 V, ma solo se entrambe le sezioni lavorano linearmente. Le slide non precisano come venga realizzata l'alimentazione del filtro. Non si può assumere automaticamente il funzionamento fra 0 e 5 V con lo schema riferito a massa.

Una possibilità progettuale, qui aggiunta per spiegare il problema, è usare come riferimento locale una tensione stabile $V_0="2,5"$ V. Se si riferiscono i nodi di segnale e le masse funzionali del filtro a questo potenziale, si applica @sezione alle variazioni $v_i=V_i-V_0$ e $v_o=V_o-V_0$. In continua si ha $V_o=2 V_0-V_i$. Il primo stadio scambia i due estremi 1,6204 e 3,3796 V, il secondo li riporta nell'ordine iniziale. Occorre comunque verificare la capacità del riferimento di sostenere le correnti e i limiti degli operazionali. È una soluzione possibile, non un dettaglio documentato della scheda.

Dopo il filtro si dispone così, nel modello lineare, di una tensione centrata a 2,5 V. Per misurare soltanto la variazione si porterà al secondo ingresso del convertitore lo stesso riferimento di centraggio.

#pagebreak(weak:true)

== Quali bit rappresentano la forza?
#fonte("02-03_Force_Sensing_pp118-166.pdf · orig. 159–166 / loc. 42–49")

=== Sottrarre il livello di centraggio

La p. 159 evidenzia lo stadio RC differenziale della @fig-catena. Nella @fig-adc-in seguiamo il ramo superiore dal filtro di Butterworth al morsetto AIN0. Il ramo inferiore conduce il riferimento di 2,5 V ad AIN1. I due segnali raggiungono il multiplexer, che seleziona la coppia da leggere. Il convertitore analogico-digitale (ADC) misura la differenza nell'ordine AIN0 meno AIN1.

#ill("adc-in", 84%, [Rete di ingresso e selezione differenziale dell'ADS1220. Fonte 02-03, p. 160.]) <fig-adc-in>

In condizioni statiche ideali le capacità non portano corrente e gli ingressi non caricano le resistenze. Sia $V_0$ il centraggio dell'amplificatore e $V_1$ il valore usato sul secondo ingresso del convertitore. Poiché il filtro ha guadagno statico complessivo positivo unitario,
$ V_"ADC"=V_"AIN0"-V_"AIN1"=(V_0+G V_"BR")-V_1=G V_"BR"+(V_0-V_1) . $ <sottrazione-adc>
Se entrambi i riferimenti valgono 2,5 V, i 3,3796 V del fondo scala positivo diventano circa 0,8796 V differenziali. Il fondo scala negativo dà circa −0,8796 V, pur mantenendo entrambi i nodi sopra massa. Se il secondo riferimento è più alto di 1 mV rimane un errore di −1 mV, pari a circa −11,37 µV all'ingresso del guadagno di @guadagno-ina. La sottrazione è eseguita dalla conversione differenziale. Una rete passiva di resistenze e condensatori non sottrae da sola un offset costante.

*Lettura della rete.* Le resistenze sono ora da 1 kΩ per ramo. Il diagramma a blocchi riporta 10 nF. Il dettaglio di p. 160 specifica 10 nF per ciascun condensatore laterale e 10–47 nF fra i due fili. I simboli di massa sono ravvicinati. Per i calcoli interpretiamo i rami accoppiati secondo la @fig-rete-simmetrica. Per sorgenti ideali, con $C_D=10$ nF si ha $2 C_D+C_"CM"=30$ nF e da @emi risulta un taglio differenziale di 5,31 kHz. Con 47 nF la somma diventa 104 nF e si scende a 1,53 kHz. In modo comune il taglio è 15,9 kHz. Questi valori sono stime della rete, non la banda del filtro digitale del convertitore.

L'amplificatore a guadagno programmabile (_programmable gain amplifier_, PGA) è impostato a 1 nell'esempio. L'amplificazione principale è già avvenuta prima del filtro. Aumentare ulteriormente il guadagno ridurrebbe il margine per i picchi e imporrebbe di ricalcolare l'intervallo differenziale ammissibile.

=== Due frequenze per la conversione delta-sigma

La p. 161 evidenzia l'ADS1220. Nella @fig-delta-sigma il modulatore delta-sigma genera una sequenza veloce. Il filtro digitale lavora su quella sequenza e il decimatore riduce il numero di risultati al secondo. Nella @fig-adc-spi la stessa catena è collocata fra gli ingressi e l'interfaccia del controllore.

#ill("delta-sigma", 72%, [Campionamento interno, filtraggio e decimazione. Fonte 02-03, p. 162.]) <fig-delta-sigma>
#ill("adc-spi", 87%, [Percorso funzionale dalla coppia selezionata al dato seriale. Fonte 02-03, p. 162.]) <fig-adc-spi>

Distinguiamo $f_S$, frequenza interna del modulatore, da $f_D$, frequenza di emissione dei dati. Questi simboli seguono p. 162. Qui $f_D$ non è il taglio differenziale usato in @emi. Se si conserva un risultato filtrato ogni $M$ passi interni, l'intervallo fra due dati è $M/f_S$ secondi,
$ M=f_S/f_D, quad T_"dato"=1/f_D=M/f_S . $ <tempo-adc>
Nello schema funzionale di p. 162 il PGA è indicato con guadagni da 1 a 128 e con la dicitura _bypassed gain stage_. Per il calcolo assumiamo il fattore unitario di p. 160. Il valore di 2 kS/s specificato per l'esempio riguarda $f_D$. Da solo non determina $f_S$ né il rapporto di decimazione.

Il modulatore osserva continuamente l'ingresso mediante sovracampionamento e retroazione. Una sequenza di livelli discreti può trasportare informazioni più fini di quanto suggerisca il singolo livello. Per esempio, una sequenza bipolare di livelli $+1$ e $-1$ con tre valori positivi ogni quattro ha media $1/2$. L'esempio illustra il ruolo della densità di impulsi. Non specifica il numero di livelli o il filtro interno del dispositivo.

*Approfondimento sul rumore sagomato.* Per capire il principio consideriamo un modello didattico del primo ordine. Il campione $x[n]$ entra in un accumulatore che sottrae l'uscita precedente. Chiamiamo $u[n]$ lo stato e $y[n]$ l'uscita quantizzata. Definiamo l'errore $e[n]=y[n]-u[n]$. Sostituiamo $u[n-1]=y[n-1]-e[n-1]$ nell'aggiornamento,
$ u[n]=u[n-1]+x[n]-y[n-1], quad
 y[n]=u[n]+e[n]=x[n]+e[n]-e[n-1] . $ <sagomatura>

Il segnale passa con coefficiente unitario. L'errore entra mediante una differenza prima. Per una componente di pulsazione digitale $Omega=2 pi f/f_S$ in radianti per campione, un ritardo di un campione moltiplica per $e^(-j Omega)$. Il modulo del fattore sull'errore è $abs(1-e^(-j Omega))=2 abs(sin(Omega/2))$. È nullo in continua e cresce fino a 2 per $Omega=pi$. Il rumore in uscita dal modulatore è quindi sagomato in frequenza. Questo modello spiega il principio senza attribuire al circuito integrato un ordine non dichiarato nella lezione.

Il filtro digitale attenua il rumore fuori banda prima di scartare campioni. Invertire queste operazioni ripiegherebbe il rumore nella banda utile. La p. 162 attribuisce al dato il significato di media filtrata sull'intervallo di conversione. I pesi effettivi dipendono dal filtro. Non si può dedurre che siano tutti identici. La stessa pagina specifica che per questa architettura non occorre un campionatore con mantenimento esterno (_sample-and-hold_).

=== Che cosa guadagna il sovracampionamento

Confrontiamo i grafici qualitativi delle pp. 163–164. Nella @fig-rumore-q l'ascissa rappresenta la frequenza e l'ordinata è indicata come potenza. La riga alta identifica la componente sinusoidale del segnale e le righe più basse il rumore di quantizzazione. La linea tratteggiata indica il livello medio ipotizzato piatto. Non sono riportati valori sperimentali di potenza o una scala assoluta in dB.

#grid(columns:(1fr,1.1fr),gutter:11pt,
 align(horizon)[#ill("rumore-q", 100%, [Banda iniziale e livello medio del rumore. Fonte 02-03, p. 163.]) <fig-rumore-q>],
 align(horizon)[#ill("decima", 100%, [Banda estesa e componenti rosse eliminate dal filtro ideale. Fonte 02-03, p. 164.]) <fig-decima>])

Nel pannello superiore della @fig-decima la frequenza di campionamento cresce di un fattore $K$, qui indipendente dal fattore dell'estensimetro. Il limite di Nyquist si sposta da $F_s/2$ a $K F_s/2$. Il segnale utile rimane alla stessa frequenza fisica. Nel pannello inferiore il filtro ideale lascia la banda iniziale e respinge il rumore segnato in rosso. Il bordo del filtro va letto sulla nuova scala orizzontale.

*Ricostruzione quantitativa del modello piatto.* Supponiamo invariata la potenza totale di rumore $P_q$ e uniformemente distribuita sulla banda positiva. La densità unilatera dopo il sovracampionamento è la potenza divisa per $K F_s/2$. Integriamola fra zero e $F_s/2$. Se il segnale non subisce perdite, la variazione del rapporto segnale-rumore in decibel è
$ P_("q,banda")=integral_0^(F_s/2) (2 P_q)/(K F_s) dif f=P_q/K,
 quad Delta "SNR"_"dB"=10 log_10 K . $ <sovracamp>
Con $K=4$ la potenza residua è un quarto e la tensione efficace di rumore si dimezza a parità d'impedenza. Si guadagnano circa 6,02 dB. Questo è il risultato per rumore piatto. Per @sagomatura si dovrebbe invece integrare la densità di errore pesata dal modulo quadrato della funzione di sagomatura e da quello del filtro effettivo. Non si ricavano i bit utili dell'ADS1220 applicando meccanicamente il risultato del modello piatto.

#pagebreak(weak:true)
=== Quantizzazione e rappresentazione con segno

Una parola di $N$ bit ammette $2^N$ configurazioni. Nel modello bipolare di p. 165, con guadagno interno unitario e riferimento $V_"ref"$, l'intervallo nominale ha ampiezza $2 V_"ref"$. Dividiamolo per il numero dei livelli per trovare il passo ideale, indicato con LSB (_least significant bit_). Un codice intero con segno $c$ identifica una tensione nominale,
$ q="LSB"=(2 V_"ref")/2^N, quad -2^(N-1)<=c<=2^(N-1)-1, quad hat(V)_"ADC"=c q . $ <adc>

Per $N=24$ e $V_"ref"=5$ V si hanno 16 777 216 livelli e $q=10/16777216$ V, circa 0,596046 µV. Il codice minimo −8~388~608 rappresenta −5 V. Il massimo positivo 8~388~607 rappresenta $5 " V"-q$. La differenza fra gli estremi rappresentabili è un passo più corta dell'ampiezza nominale. Finché si resta lontani dalla saturazione, arrotondare al livello più vicino dà un errore di modulo al più $q/2$. La p. 165 chiama il passo la minima variazione idealmente distinguibile. In prossimità di una soglia anche un cambiamento più piccolo può cambiare il codice. Il passo misura la distanza tra i livelli, non la sensibilità in presenza di rumore.

*Dal bus alla tensione.* La p. 162 specifica il complemento a due. Se la parola è stata letta come intero senza segno $U$, il bit più significativo vale $+2^(N-1)$ nel conteggio senza segno e $-2^(N-1)$ nel conteggio con segno. Quando è posto a uno bisogna quindi sottrarre $2^N$. Ad esempio la parola esadecimale #raw("C00000") a 24 bit vale 12~582~912 senza segno. Si ottiene $c=12582912-16777216=-4194304$ e quindi −2,5 V. È un esempio di formato del convertitore, esterno all'escursione nominale della catena di p. 140.

=== Da dove viene la regola dei 6 dB per bit

*Derivazione della formula delle pp. 163 e 165.* Supponiamo un convertitore ideale senza sovraccarico e un ingresso che visiti abbastanza livelli da poter modellare l'errore come uniforme fra $-q/2$ e $q/2$, a media nulla e non correlato al segnale. La densità vale $1/q$. Il valore quadratico medio si ottiene integrando il quadrato dell'errore,
$ sigma_q^2=1/q integral_(-q/2)^(q/2) e^2 dif e
 =1/q ((q/2)^3-(-q/2)^3)/3=q^2/12 . $ <rumore-adc>
Per una sinusoide di picco al limite del fondo scala, la tensione efficace tende a $V_"ref"/sqrt(2)$. Dividiamola per $q/sqrt(12)$, sostituiamo @adc e passiamo ai decibel,
$ "SNR"_"ADC"=20 log_10 (sqrt(3/2) 2^N)
 =20 N log_10 2+10 log_10 (3/2) approx ("6,02" N+"1,76") " dB" . $ <snr-adc>
La convenzione in questa espressione è che il valore numerico complessivo sia in dB. I 6,02 dB per bit corrispondono al dimezzamento del passo a intervallo fissato. La costante 1,76 dB dipende dalla sinusoide. Una forza quasi statica che rimane nello stesso intervallo di quantizzazione può avere un errore sistematico quasi costante. In tale caso il modello uniforme non descrive necessariamente la traccia temporale.

Con 24 bit, usando i logaritmi senza arrotondamenti intermedi, il limite teorico di questa prova è circa 146,26 dB. La p. 165 chiede che la gamma del convertitore copra quella del sensore, indicata come $"SNR"_"ADC">"DR"_"sensore"$. Il confronto ha senso se segnale, banda e criterio di rumore sono coerenti. La fonte indica fino a 20 bit effettivi in condizioni favorevoli di basso rumore e avverte di non interpretare i 24 bit a 2 kS/s come altrettanti bit privi di rumore. Frequenza dei dati, guadagno, riferimento e rumore degli stadi analogici influenzano il risultato. Una risoluzione effettiva ottenuta da una misura di rumore e un numero di bit calcolato da una prova sinusoidale con distorsione richiedono criteri distinti.

#pagebreak(weak:true)
=== Dal codice alla forza e ritorno

La catena impiega in modulo soltanto circa $"0,8796"/5$ dell'intervallo positivo dell'ADC. A pari rumore una sinusoide di tale ampiezza perde circa 15,1 dB rispetto alla sinusoide a piena scala. La sola quantizzazione ideale darebbe allora circa 131,2 dB prima di ulteriori limitazioni di banda. Il passo riportato al ponte vale $q/G approx "6,78"$ nV. È un limite nominale che non include rumore, deriva né incertezza della taratura.

Per una verifica completa assumiamo un sensore lineare con portata *ipotetica* di ±100 N, sensibilità di fondo scala 2 mV/V e riferimento comune da 5 V. Chiamiamo $c_0$ il codice di zero osservato. Usiamo la relazione raziometrica @raziometrico con $s(F)=s_B F/F_"FS"$. Trascurando per il momento l'arrotondamento del codice, la relazione diretta e l'inversa sono
$ c-c_0 approx 2^(N-1) G s_B F/F_"FS", quad
 hat(F)=(F_"FS" (c-c_0))/(2^(N-1) G s_B) . $ <codice-forza>

Con 50 N il ponte produce 5 mV. L'INA333 aggiunge circa 0,439783 V al riferimento di 2,5 V. Dopo l'assestamento del filtro l'ADC vede la sola differenza di 0,439783 V. Dividendo per il passo ideale si ottengono circa 737 833 conteggi oltre lo zero. A 100 N i conteggi sono circa 1 475 666. È importante usare $G=1+100/"1,15"$ fino alla fine. Usando direttamente 88 si troverebbero circa 1 476 395 conteggi al fondo scala. Nella stima di una forza reale un errore di guadagno può superare di gran lunga il singolo passo.

La formula inversa dà circa 67,8 µN per conteggio in questo esempio. Per misurare la risoluzione effettiva acquisirei una serie a carico costante con gli stessi filtri e la stessa frequenza della prova. Convertirei lo scarto dei codici in forza usando la pendenza misurata e specificherei durata, banda e criterio di distinguibilità. Ripeterei con carichi crescenti e decrescenti per separare rumore a breve termine e isteresi.

=== Quando è disponibile una nuova misura?

La p. 166 fissa $f_D=2000$ risultati al secondo. Per @tempo-adc il periodo è $1/2000$ s, cioè 500 µs. A 50 Hz un periodo meccanico dura 20 ms e comprende 40 intervalli di uscita. Avere 40 dati per periodo non elimina lo sfasamento analogico calcolato nel paragrafo precedente.

In modalità continua ci si aspetta un nuovo codice ogni 500 µs a regime. Il segnale di dato pronto (_data ready_, DRDY) indica quando acquisire tramite SPI il risultato della conversione. Il filtro a singolo ciclo di assestamento menzionato a p. 166 richiede comunque il successivo risultato completo dopo un cambio di canale, guadagno o riferimento. Una lettura immediata non costituisce per ciò stesso una misura nella nuova configurazione. Il periodo dei dati non basta a determinare il ritardo totale fra contatto e intervento del controllore. Servono anche la dinamica analogica, la risposta digitale, il trasferimento e la temporizzazione del programma.

== Estensione alla misura della torsione
#fonte("Approfondimento meccanico a partire da 02-02, p. 96, e dal ponte di pp. 71–78. La derivazione e l'esempio sono aggiunti per lo studio.")

Nella @fig-carichi compare anche il momento torcente $M_t$. Pensiamo all'albero che trasmette coppia a un dito. Una griglia parallela all'asse può leggere bene lo sforzo normale e tuttavia dare un segnale nullo in torsione pura al primo ordine. Il motivo si vede osservando una piccola porzione di superficie. Un rettangolo con lati assiale e circonferenziale si deforma in un parallelogramma. I lati cambiano angolo, mentre una diagonale si allunga e l'altra si accorcia.

=== Dalla rotazione alla deformazione di taglio

Consideriamo un albero circolare di asse $z$, materiale omogeneo isotropo in elasticità lineare e piccole deformazioni. Lontano dai vincoli assumiamo torsione uniforme, con sezioni che ruotano rigidamente nel loro piano. Sia $phi(z)$ la rotazione in radianti e $phi'$ la rotazione per unità di lunghezza. Due sezioni distanti $dif z$ ruotano relativamente di $dif phi=phi' dif z$. A distanza $r$ dall'asse lo spostamento tangenziale relativo è $r dif phi$. Dividendo per la distanza fra le sezioni si trova lo scorrimento angolare ingegneristico $gamma=r phi'$. Il suo segno è positivo per spostamento verso la direzione circonferenziale positiva al crescere di $z$.

Indichiamo con $G_s$ il modulo di elasticità tangenziale in Pa. La tensione di taglio è $tau=G_s gamma$. Su un elemento $dif A$ la forza tangenziale $tau dif A$ agisce con braccio $r$. Integrando i momenti si ottiene
$ M_t=integral_A r tau dif A=G_s phi' integral_A r^2 dif A=G_s J_p phi', quad
 gamma(r)=(M_t r)/(G_s J_p) . $ <torsione>
Il momento polare di area $J_p$ ha unità m⁴. Per un anello di raggi interno $r_i$ ed esterno $r_e$ sommiamo corone di area $2 pi r dif r$. L'integrale di $2 pi r^3$ dà $J_p=pi/2 (r_e^4-r_i^4)$. Basta porre $r_i=0$ per l'albero pieno. Per sezioni non circolari la deformazione può includere ingobbamento e il momento polare non è in generale la costante torsionale da usare.

=== Perché orientare le piste a 45 gradi

Sviluppiamo localmente la superficie su un piano con coordinate assiale e circonferenziale. In torsione pura un segmento unitario inclinato di $theta$ rispetto all'asse ha componenti iniziali $cos theta$ e $sin theta$. Lo scorrimento aggiunge $gamma cos theta$ alla componente circonferenziale. Il quadrato della nuova lunghezza è $cos^2 theta+(sin theta+gamma cos theta)^2=1+2 gamma sin theta cos theta+gamma^2 cos^2 theta$. Applicando $sqrt(1+x) approx 1+x/2$ e sottraendo 1, al primo ordine rimane
$ epsilon_theta approx gamma sin theta cos theta=gamma/2 sin(2 theta), quad
 epsilon_(+45 degree)=gamma/2, quad epsilon_(-45 degree)=-gamma/2 . $ <griglie-torsione>
Il fattore due è essenziale. Una griglia singola a 45° misura metà dello scorrimento angolare. Le griglie a 0° e 90° non rispondono a questo taglio puro al primo ordine.

Se si aggiungono deformazioni normali $epsilon_z$ ed $epsilon_c$ lungo i due assi, i due lati del segmento si allungano proporzionalmente alle rispettive componenti. Nello stesso sviluppo si aggiungono $epsilon_z cos^2 theta+epsilon_c sin^2 theta$. Entrambe le orientazioni a ±45° ricevono quindi lo stesso contributo $(epsilon_z+epsilon_c)/2$. Una coppia locale lo elimina per differenza, insieme alla deriva comune, se le due griglie campionano lo stesso stato di deformazione.

Montiamo due coppie in punti diametralmente opposti, ciascuna con gli angoli riferiti al verso circonferenziale locale. Colleghiamo le piste a +45° ai rami 1 e 3 e quelle a −45° ai rami 2 e 4 di @combinazione. Ogni differenza locale vale $gamma$, dunque $epsilon_T=2 gamma$. Usando @torsione alla superficie,
$ (Delta E_0)/E_b approx K/2 gamma(r_e)=(K M_t r_e)/(2 G_s J_p), quad
 M_t approx (2 G_s J_p)/(K r_e) (Delta E_0)/E_b . $ <ponte-torsione>
Se si orienta la seconda coppia secondo la stessa diagonale vista nel disegno frontale senza controllare il verso tangenziale sul retro, si rischia di sottrarre i due contributi. Per controllare il montaggio si può applicare una coppia nota e invertire il verso. Il segnale utile dovrebbe invertirsi mentre un errore costante di zero rimane invariato.

*Esempio costruito.* Con albero pieno di raggio 10 mm, $G_s=80$ GPa e $M_t=10$ N m, risulta $J_p approx "1,5708" dot 10^(-8)$ m⁴. Alla superficie la tensione di taglio vale circa 6,37 MPa e $gamma approx "79,58" dot 10^(-6)$. Le due direzioni sentono circa ±39,79 µm/m. Con $K=2$ e 5 V di alimentazione il ponte completo dà $5 dot "79,58" dot 10^(-6)$ V, circa 398 µV. Il momento ottenuto dall'inversa ha dimensioni Pa m⁴/m, ossia N m.

#pagebreak(weak:true)
== Preparazione all'esame orale
#fonte("Domande proposte per l'autovalutazione sul capitolo B. Le risposte collegano i risultati ricavati nei paragrafi precedenti.")

=== Concetti, formule e disegni da ricostruire

Una buona esposizione può partire dal tubo e arrivare fino al codice, dichiarando ogni volta quale grandezza cambia. La forza produce una tensione meccanica in Pa. L'elasticità la converte in deformazione adimensionale. La griglia cambia resistenza in ohm. Il ponte produce una differenza in volt. Il condizionamento adatta impedenze, banda e scala. Il convertitore assegna un intero con segno. Per tornare alla forza occorre conoscere la taratura di tutta la catena.

Alla lavagna disegnerei per prima la @fig-griglia e ricaverei @volume prima di eliminare il termine quadratico. Passerei alla @fig-nodi segnando $V_B-V_A$ e calcolando i due potenziali rispetto a massa. Dalla @ponte ricaverei sia il quarto esatto sia la somma alternata. Disegnerei poi sulla stessa sezione le griglie della @fig-trazcinque e della @fig-flessdue. Lo scambio di rami deve spiegare quale contributo si somma e quale si annulla.

Per la parte elettronica ricostruirei i due nodi di @fig-butter, indicando prima le correnti e poi il segno statico del guadagno. Sul piano complesso sceglierei i quattro poli stabili a partire da @poli-butter. Sul piano delle frequenze disegnerei le repliche della @fig-repliche, distinguendo il limite della banda utile dal taglio del filtro. Infine disegnerei il percorso del segnale e del riferimento fino ad AIN0 e AIN1.

=== Domande introduttive e di comprensione

*Perché la griglia risponde alla deformazione e non direttamente alla forza?* La variazione di resistenza dipende dalla geometria della pista e dalla sua resistività. La stessa deformazione può essere prodotta da forze diverse se cambiano area o modulo elastico. A parità di lettura estensimetrica, raddoppiare l'area in trazione uniforme raddoppia la forza necessaria. Prima di dichiarare una sensibilità in V/N devo sapere dove passa il carico, come si deforma la struttura e come è orientata la griglia. Un controllo successivo consiste nel chiedere se la griglia faccia una media su una zona a deformazione variabile.

*Il fattore di griglia vale sempre due?* Nel modello a volume e resistività costanti, la lunghezza e l'inverso dell'area aumentano dello stesso fattore. Il loro prodotto produce il quadrato in @volume. Due è la pendenza iniziale della variazione relativa di resistenza. La contrazione effettiva può differire da quella del modello e anche la resistività può dipendere dalla deformazione. Userei il fattore di taratura della griglia, verificando poi il trasduttore assemblato con carichi noti. Aggiungere nuovamente la contrazione a un fattore già misurato conterebbe due volte parte della risposta.

=== Domande matematiche e di confronto

*Come verificare il segno e la linearità di un ponte senza ricordarne la formula?* Fisso i terminali della misura e aumento mentalmente una sola resistenza. Nella @fig-nodi se aumenta quella superiore sinistra il potenziale sinistro scende e l'uscita cresce. Poi calcolo i due partitori. Nel quarto di ponte il denominatore cambia col carico e ottengo @quarto. Se le due resistenze di uno stesso partitore variano di quantità opposte, la somma resta costante e la risposta rispetto all'incremento resistivo può essere esattamente lineare. Chiederei infine se anche l'incremento resistivo è lineare nella forza.

*Due griglie su facce opposte misurano trazione o flessione?* Dipende dalla combinazione elettrica. Scrivo $a+b+t$ e $a-b+t$. Se le sottraggo, rimane $2b$. Se le sommo, ritrovo $2a+2t$, per cui devo ancora eliminare la temperatura. Con le due trasversali opportunamente collegate posso ottenere @trazione-mista. Se le griglie sono a distanze diverse dall'asse neutro una parte della flessione sopravvive alla somma. Nel capitolo successivo il problema diventa distinguere più componenti di carico da più uscite indipendenti.

#pagebreak(weak:true)
*Perché il differenziale può leggere un disturbo uguale sui due ingressi?* Seguendo @differenziale, il peso del primo ingresso dipende da entrambi i rapporti resistivi e il peso del secondo da uno soltanto. Imporre lo stesso segnale ai due ingressi lascia il termine $A_c V_c$ della @modi. Anche con rapporti interni ideali, due reti esterne non simmetriche possono già avere convertito il disturbo in differenza. Per separare i due effetti proverei prima l'amplificatore da solo con ingressi collegati insieme e poi ripeterei l'eccitazione comune a monte della rete.

=== Domande applicative e trasversali

*Si può correggere digitalmente un alias?* Mostrerei l'identità fra i campioni dei due coseni a 1960 e 40 Hz per 2 kHz. Un algoritmo che riceve gli stessi numeri non può distinguere le due origini senza altre informazioni. Prima del primo campionamento interviene il filtro analogico. Prima di ridurre il ritmo dei dati si può invece usare un filtro digitale perché i campioni a frequenza maggiore sono ancora disponibili. In una presa robotica cancellare in seguito tutta la banda attorno a 40 Hz potrebbe rimuovere un indizio di scorrimento.

*Perché un quarto ordine con modulo quasi unitario a 50 Hz può creare problemi al controllo?* A 50 Hz abbiamo ottenuto circa −78° di fase. In un anello che attraversa il guadagno unitario vicino a quella frequenza la rotazione si somma a quelle del processo e degli altri stadi. Non posso stabilire la stabilità dal solo filtro. Devo ricostruire il trasferimento d'anello, includere campionamento e ritardi e confrontare il margine risultante con il requisito. Questo distingue il progetto di un'acquisizione per registrare dati da quello di una misura usata in retroazione.

*Come dimostrare sul robot che i 24 bit sono sufficienti?* Partirei dalla minima variazione di forza che il compito richiede di distinguere. La trasformerei in conteggi con la taratura misurata e controllerei che i picchi non saturino gli stadi interni. Acquisirei prove a carico costante e variazioni note nella banda di interesse. Confronterei gli scarti con il segnale previsto, cambiando temperatura e verso del carico. Il numero di bit fissa il formato e il passo nominale. La prova finale riguarda insieme rumore, deriva, sensibilità, banda e tempi di aggiornamento.

*Quando una sola uscita smette di bastare?* Se lo stesso ponte sente sia trazione sia flessione, una relazione del tipo $y=k_1 N+k_2 M$ fornisce un solo vincolo per due incognite. Aggiungere un secondo ponte con coefficienti proporzionali ripete quel vincolo. Servono risposte indipendenti e sufficientemente diverse da resistere agli errori di lettura. Questa è la domanda di progetto da cui partiremo nel @cap-C.
