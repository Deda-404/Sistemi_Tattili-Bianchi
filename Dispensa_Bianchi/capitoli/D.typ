#import "../stile.typ": *
#pagebreak(weak: true)
= Ricostruire il contatto da forza e momento <cap-D>

== Quali azioni mantengono la presa?
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 226–243 / loc. 1–18. Le slide richiamano Dahiya et al., Bicchi, Salisbury e Brock (1993), Bicchi (1994) e il capitolo di Prattichizzo e Trinkle (2016).")

=== Dalla misura al polso alle azioni delle dita

La mano di Salisbury nella @fig-salisbury stringe un oggetto con più dita. Immaginiamo di aumentare la spinta di due dita opposte lungo la loro congiungente. Le forze aggiuntive sono uguali in modulo, contrarie e sulla stessa retta. La risultante e il momento complessivo restano invariati. Il sensore al polso può quindi leggere lo stesso torsore mentre la compressione locale cresce fino a danneggiare l'oggetto.

#ill("salisbury", 39%, [Mano di Salisbury in presa. Fonte 03b, p. 226, Handbook of Robotics (2016).]) <fig-salisbury>

Nella classificazione di Dahiya già discussa nel capitolo A, le pp. 226–227 evidenziano prima il legame fra misura intrinseca e controllo della presa, poi il compito di percezione per l'azione. Le pp. 228–229 propongono di prevedere il comportamento del sistema mano–oggetto quando variano le forze e le coppie esterne. Mantenere la presa significa trovare azioni che equilibrino i disturbi senza perdere il contatto né superare l'attrito o i limiti di attuazione. Per un disturbo ignoto occorre specificare almeno quali disturbi si vogliono tollerare, oppure misurare e correggere l'azione mentre il carico cambia.

Consideriamo la presa a tre dita della @fig-tre-dita. Il corpo isolato per il bilancio è il cilindro. Le azioni indicate con $bold(t)_i$ sono quelle esercitate dalle dita sull'oggetto nei punti $c_i$. La freccia $bold(w)$ rappresenta il disturbo esterno, che in generale comprende anche un momento. Le azioni del cilindro sulle dita hanno versi opposti.

#ill("tre-dita", 48%, [Tre contatti sul cilindro e disturbo esterno. Fonte 03b, p. 238, schema delle pp. 230–236.]) <fig-tre-dita>

La terna fissa permette di confrontare le direzioni nello spazio. La terna legata al corpo si muove con il cilindro. Per sommare momenti occorre prima scegliere lo stesso polo e la stessa base per tutti i termini, come nel § 3.1. Per verificare l'attrito è invece più comodo ragionare nella base locale di ogni contatto. In particolare la direzione verso l'interno del cilindro cambia da un dito all'altro.

=== Quali componenti trasmette il contatto?

Anticipiamo i modelli delle pp. 239–242, necessari per contare le incognite di p. 230. In ciascun punto prendiamo due tangenti ortogonali e una normale unitaria $bold(n)$ nel verso della forza compressiva esercitata dal dito sull'oggetto. Gli assi locali sono $x,y,z$ con $z$ lungo $bold(n)$. Questa scelta è opposta alla normale uscente dall'oggetto. Conviene sempre specificare il corpo sul quale si disegna la forza.

Indichiamo con $bold(v)_"rel"$ la differenza tra le velocità dei punti materiali della mano e dell'oggetto che in questo istante coincidono e con $bold(omega)_"rel"$ la differenza tra le velocità angolari. Si confrontano i moti dei corpi al contatto. Il luogo geometrico del contatto può spostarsi lungo una superficie anche in rotolamento senza scorrimento. Il modello prescrive quali componenti relative si annullano durante il mantenimento del vincolo. La @tab-contatti riporta, sulle stesse direzioni, le azioni che il modello ammette.

#figure(table(columns:(1.1fr,1.3fr,1.45fr,.55fr),
 table.header([Modello],[Azioni locali],[Componenti relative nulle],[Numero]),
 [PwoF],[$f_z$],[$v_z$],[1],
 [HF],[$f_x,f_y,f_z$],[$v_x,v_y,v_z$],[3],
 [SF],[$f_x,f_y,f_z,m_z$],[$v_x,v_y,v_z,omega_z$],[4]
),caption:[Contatto persistente e aderenza nei modelli con attrito. Fonte 03b, pp. 240–242.]) <tab-contatti>

*Punto senza attrito* (_point contact without friction_, PwoF). La superficie è scivolosa e la zona di contatto è molto piccola. La componente normale delle velocità deve coincidere finché il contatto persiste. Si possono avere due velocità relative tangenziali e tre rotazioni relative. Il dito spinge ma non tira. Se $g$ è la distanza normale fra superfici, in un modello rigido senza adesione si possono esprimere apertura e chiusura mediante
$ g>=0, quad f_z>=0, quad g f_z=0 . $ <complementarita>
È una formulazione supplementare del vincolo unilaterale. Un distacco positivo impone forza nulla. Una forza positiva richiede distanza nulla. Con $g=f_z=0$ occorre esaminare anche il moto per stabilire se i corpi resteranno a contatto.

*Punto con attrito* (_hard finger_, HF). Una piccola zona ruvida può sostenere forze tangenziali senza una coppia locale apprezzabile. Durante l'aderenza coincidono le tre velocità di traslazione del punto. Il modello lascia libere le rotazioni relative. Questo non significa che la forza non produca un momento rispetto al centro di massa. Il braccio del punto è generalmente non nullo.

*Dito morbido* (_soft finger_, SF). Una zona di contatto estesa e con attrito può contrastare anche la rotazione relativa intorno alla normale. Due forze tangenziali opposte, applicate a due punti distinti della zona, possono avere somma nulla e produrre una coppia. Nel modello di p. 242 si conserva la sola coppia normale $m_z$. Restano libere le due rotazioni intorno agli assi tangenti. Il modello non assegna una capacità torsionale illimitata e la slide non dà una legge quantitativa per il limite simultaneo su forza tangenziale e torsione.

*Perché azioni e vincoli si corrispondono?* La potenza relativa della forza e della coppia locali è
$ cal(P)_"rel"=bold(f)^T bold(v)_"rel"+bold(m)^T bold(omega)_"rel" . $ <potenza-contatto>
Un vincolo ideale in aderenza non compie lavoro relativo sui moti consentiti. Se una componente di velocità è libera di assumere qualunque valore mantenendo nulle le altre, il coefficiente che la moltiplica deve annullarsi. Se la velocità è vincolata a zero, la reazione corrispondente può invece essere non nulla. Questa dualità spiega la tabella. In scorrimento si deve considerare la dissipazione per attrito e non si può continuare a imporre velocità tangenziale relativa nulla.

=== Quanto attrito è disponibile?

La @fig-cono-hf ingrandisce il contatto $c_2$ della p. 230. La figura è nello spazio delle forze, con i tre assi in newton. A una quota $f_z$ fissata, le due componenti tangenziali ammissibili riempiono un disco di raggio $mu f_z$, dove $mu>=0$ è il coefficiente di attrito statico adimensionale.

#ill("cono-hf", 34%, [Cono di attrito di un contatto HF. Fonte 03b, p. 230.]) <fig-cono-hf>

Scomponiamo la forza nella parte normale e in quella tangenziale $bold(f)_t=bold(f)-f_z bold(n)$ con $f_z=bold(n)^T bold(f)$. Applicando il modello di Coulomb in aderenza otteniamo
$ f_z>=0, quad norm(bold(f)_t)=sqrt(f_x^2+f_y^2)<=mu f_z,
 quad tan beta=(mu f_z)/f_z=mu quad (f_z>0) . $ <cono-hf>
Il semiangolo al vertice è $beta=arctan mu$. Il quoziente deriva dal triangolo rettangolo formato dall'altezza e dal raggio della sezione. Il bordo è la condizione limite di aderenza. Può essere raggiunto con velocità relativa ancora nulla. Un vettore esterno al cono non è realizzabile in equilibrio aderente con quei parametri. Al vertice si annullano tutte e tre le componenti. Per $mu=0$ rimane la sola semiretta del modello PwoF.

*Esempio costruito.* Con $mu="0,5"$ e $f_z=10$ N il raggio è 5 N e $beta approx "26,57" degree$. Una richiesta $(f_x,f_y)=(3,4)$ N è al limite. Una richiesta $(4,4)$ N è impossibile a quella compressione, anche se ogni componente è inferiore a 5 N. Servirebbero almeno $sqrt(32)/"0,5" approx "11,31"$ N. Due vincoli separati sui moduli delle componenti sostituirebbero il disco con un quadrato che ne ammette anche gli angoli esterni.

=== Costruzione della matrice di presa

Torniamo al cilindro delle pp. 230–232. Indichiamo con $d$ il numero totale di componenti di contatto, indicato con $t$ all'esponente nelle slide, per distinguerlo dal vettore $bold(t)$. Con tre HF si hanno $d=9$ componenti in newton. Esprimiamo tutte le forze nella base comune di p. 232, con origine nel centro di massa $O$ e assi paralleli a quelli della base fissa. Poniamo $bold(r)_i=c_i-O$ in metri. Il torsore esterno $bold(w)$ è riferito a $O$,
$ bold(t)=vec(bold(f)_1,bold(f)_2,bold(f)_3) in RR^9, quad
 bold(f)_i=vec(f_(i x),f_(i y),f_(i z)), quad
 bold(w)=vec(bold(f)_"est",bold(m)_"est") in RR^6 . $ <azioni-presa>
Il vettore $bold(f)_"est"$ comprende le forze esterne diverse dalle azioni delle dita, per esempio il peso. Il momento esterno comprende le coppie libere e i momenti delle forze esterne rispetto al polo scelto. Il peso di un corpo in campo uniforme non produce momento rispetto al suo centro di massa.

Imponiamo accelerazioni nulle e assenza di termini inerziali nel bilancio statico. Per ciascun dito la forza entra direttamente nella prima equazione. Nella seconda entra il prodotto vettoriale con il braccio,
$ sum_(i=1)^3 bold(f)_i+bold(f)_"est"=bold(0), quad
 sum_(i=1)^3 bold(r)_i times bold(f)_i+bold(m)_"est"=bold(0) . $ <bilancio-presa>
Usiamo @antisimmetrica per scrivere il momento come prodotto di una matrice per una colonna. Sulla prima coordinata si legge $r_(i y) f_(i z)-r_(i z) f_(i y)$, per cui la prima riga del blocco inferiore è $[0 quad -r_(i z) quad r_(i y)]$. Le altre due si ottengono per permutazione ciclica. Affiancando i contributi nasce la *matrice di presa* (_grasp matrix_),
$ G=mat(I_3,I_3,I_3;S(bold(r)_1),S(bold(r)_2),S(bold(r)_3)) in RR^(6 times 9), quad
 G bold(t)=-bold(w) . $ <presa>
Le tre righe superiori sono adimensionali, le tre inferiori hanno coefficienti in metri. La prima colonna, per esempio, restituisce la forza unitaria lungo $x$ del primo contatto e il momento con componenti $0,r_(1 z),-r_(1 y)$. Il segno meno davanti al disturbo deriva dal bilancio sull'oggetto. Se si misurano le reazioni sulle dita bisogna invertire il verso prima di usare questa convenzione.

*Come cambiano i blocchi se il sensore usa assi locali?* Sia $R_i$ la rotazione che porta le componenti locali nella base comune e sia $bold(n)_i$ la sua terza colonna. La forza nella base comune è $R_i bold(f)_i^"loc"$. Per i tre modelli, i blocchi che agiscono sulle rispettive componenti locali della @tab-contatti diventano
$ G_i^"PwoF"=mat(bold(n)_i;S(bold(r)_i)bold(n)_i), quad
 G_i^"HF"=mat(R_i;S(bold(r)_i)R_i), quad
 G_i^"SF"=mat(R_i,bold(0);S(bold(r)_i)R_i,bold(n)_i) . $ <blocchi-presa>
Le dimensioni sono $6 times 1$, $6 times 3$, $6 times 4$. Per SF la colonna aggiunta moltiplica una coppia in N m che non genera forza. Si possono affiancare anche blocchi diversi. Per applicare il cono a forze già espresse in base comune si usa $R_i^T$ oppure la proiezione sulla normale. Usare un unico asse verticale come normale di tutti i contatti laterali sarebbe errato.

=== Quando l'equilibrio è possibile?

La p. 233 richiede $bold(w) in cal(R)(G)$. Il segno di $bold(w)$ non cambia il test perché l'immagine di una matrice è un sottospazio. Per risolvere l'uguaglianza con ogni torsore serve rango sei. È una proprietà del sistema lineare privo di vincoli. L'insieme dei torsori ottenibili con forze nei coni può essere molto più piccolo e non è in generale simmetrico rispetto allo zero.

*Verifica geometrica per tre HF.* Consideriamo un vettore $(bold(u)^T,bold(omega)^T)^T$ nel nucleo di $G^T$. Lo interpretiamo come velocità lineare e angolare dell'oggetto. Per la trasposizione dei blocchi, $S(bold(r)_i)^T bold(omega)=bold(omega) times bold(r)_i$. La condizione di nucleo dice che ogni punto di contatto ha velocità nulla,
$ bold(u)+bold(omega) times bold(r)_i=bold(0) quad forall i
 quad => quad bold(omega) times (bold(r)_i-bold(r)_1)=bold(0) . $ <rango-presa>
L'implicazione si ottiene sottraendo l'equazione del primo contatto. Se i tre punti non sono allineati, $bold(omega)$ dovrebbe essere parallela a due direzioni indipendenti. Dunque è nulla, e così anche $bold(u)$. Il nucleo sinistro è nullo e il rango è sei. Se i contatti distinti sono allineati, una rotazione attorno alla loro retta lascia fermi tutti i punti. Le sole forze puntuali non possono equilibrare una coppia pura lungo quella retta.

Con rango pieno per righe una particolare inversa destra si ottiene trasponendo il ragionamento dei minimi quadrati del § 3.3. Per ogni $bold(z)!=bold(0)$ si ha $bold(z)^T G G^T bold(z)=norm(G^T bold(z))^2>0$. Pertanto
$ G^R=G^T (G G^T)^(-1), quad G G^R=I_6, quad
 bold(t)_0=-G^R bold(w) . $ <destra-g>
La scelta delle scale è importante per il calcolo numerico, specialmente quando si confrontano norme di forze e momenti. Se il rango è minore di sei e il carico è compatibile, si può scegliere una soluzione particolare risolvendo il sistema ristretto all'immagine. Non esiste allora un'inversa destra su tutto $RR^6$.

=== Forze interne e distribuzione ottima

Se $bold(t)_0$ e $bold(t)$ equilibrano lo stesso disturbo, sottraendo le equazioni troviamo $G(bold(t)-bold(t)_0)=bold(0)$. Viceversa aggiungere alla soluzione particolare un vettore del nucleo conserva il bilancio. Indichiamo con $A in RR^(d times h)$ una matrice le cui colonne formano una base del nucleo, con $h=d-"rank"(G)$. La famiglia di p. 233 è
$ cal(R)(A)=ker G, quad bold(t)=bold(t)_0+A bold(x), quad
 bold(x) in RR^h, quad G A=0 . $ <interne>
Per tre HF non allineati $h=9-6=3$. Una forza interna è un insieme di azioni con torsore totale nullo. Non è necessariamente piccola. Applicare nei punti $c_1,c_2$ le forze opposte $bold(f),-bold(f)$ produce momento $(bold(r)_1-bold(r)_2) times bold(f)$, nullo se la forza è parallela alla congiungente. Il nucleo descrive queste variazioni algebriche, comprese quelle che porterebbero una delle dita a tirare.

La soluzione di @destra-g è ortogonale al nucleo perché appartiene all'immagine di $G^T$. Con soli HF e scale comuni vale $norm(bold(t))^2=norm(bold(t)_0)^2+norm(A bold(x))^2$. La soluzione di norma minima può quindi fornire troppo poco serraggio. A p. 234 si sceglie una funzione costo $V$ e si trasformano i vincoli fisici in disuguaglianze sui parametri interni a disturbo fissato,
$ hat(bold(x))=arg min_(bold(x)) V(bold(x),bold(w)) quad "con" quad
 g_i (bold(x))<=0, quad hat(bold(t))=-G^R bold(w)+A hat(bold(x)) . $ <ottimo-presa>
Per esempio, per ogni dito si sostituiscono le componenti di @interne in $-f_z<=0$, $norm(bold(f)_t)-mu f_z<=0$ e $f_z-f_(z,max)<=0$. Altri vincoli riguardano le coppie dei motori. Se si confrontano anche coppie locali e forze occorrono pesi con unità coerenti. La slide lascia libero il criterio. L'esempio che segue ne specifica uno.

=== Un cilindro che tende a scendere e a ruotare

*Esempio costruito.* Tre contatti HF sono sullo stesso piano orizzontale passante per il centro di massa, a intervalli di $120 degree$ su un cilindro di raggio $R="0,04"$ m. Il disturbo ha forza verticale $-W bold(e)_z$ con $W=12$ N e coppia $T bold(e)_z$ con $T="0,12"$ N m. In questo esempio $bold(e)_z$ è l'asse *globale* del cilindro, mentre le tre normali locali sono radiali entranti. Per ogni contatto $mu="0,5"$ e la compressione non deve superare 10 N.

Indichiamo con $bold(e)_(r i)$ il versore radiale uscente e con $bold(e)_(theta i)=bold(e)_z times bold(e)_(r i)$ il versore circonferenziale. Le tre direzioni radiali sommano a zero e lo stesso vale per le tre tangenti circonferenziali. Con $bold(r)_i=R bold(e)_(r i)$ proponiamo la famiglia simmetrica
$ bold(f)_i=-P bold(e)_(r i)+u bold(e)_z-s bold(e)_(theta i),
 quad bold(r)_i times bold(f)_i=-R u bold(e)_(theta i)-R s bold(e)_z . $ <cilindro-presa>
La prima componente della forza è la compressione, le altre due sono tangenziali alla superficie. Il momento della compressione è nullo perché la sua retta passa per il centro. Sommando le tre forze rimane $3u bold(e)_z$. Sommando i momenti rimane $-3 R s bold(e)_z$. L'equilibrio fissa
$ u=W/3=4 " N", quad s=T/(3 R)=1 " N", quad
 P>=sqrt(u^2+s^2)/mu=2 sqrt(17) " N" approx "8,246" " N" . $ <serraggio-cilindro>
La compressione $P$ è un parametro interno. Il valore zero risolve i bilanci ma richiederebbe 4,123 N di forza tangenziale senza alcuna compressione. Ogni $P$ fra 8,246 N circa e 10 N è invece compatibile con il modello, usando per l'estremo inferiore il valore esatto.

*Come scegliere fra le soluzioni?* Minimizzando la somma dei quadrati delle forze nella famiglia simmetrica si minimizza $3(P^2+u^2+s^2)$, crescente per $P>0$. Si ottiene l'estremo inferiore, proprio sul bordo. Se invece imponiamo almeno 0,3 N di margine tangenziale per dito, $mu P-sqrt(17)>= "0,3"$ richiede $P>= "8,8462"$ N circa. Con 9 N il margine è circa 0,377 N e il limite di compressione è rispettato. A parità di coppia, il massimo peso per 9 N di serraggio simmetrico è $3 sqrt(("0,5" dot 9)^2-1^2) approx "13,16"$ N. L'aumento tollerabile non è quindi pari al semplice triplo del margine sul modulo.

*È possibile ridurre il serraggio totale con una distribuzione asimmetrica?* Chiamiamo $u_i$ e $s_i$ le componenti con gli stessi versi di @cilindro-presa, e $P_i$ le compressioni locali. Il bilancio verticale e quello della coppia assiale impongono $sum_i u_i=W$ e $sum_i s_i=T/R$. Applicando prima la disuguaglianza triangolare in due dimensioni, poi il cono di ciascun dito,
$ sqrt(W^2+(T/R)^2)=norm(sum_i vec(u_i,s_i))
 <=sum_i sqrt(u_i^2+s_i^2)<=mu sum_i P_i . $ <necessario-cilindro>
La distribuzione simmetrica raggiunge l'uguaglianza senza il margine aggiuntivo. Soddisfa anche le altre quattro equazioni del bilancio, quindi realizza il minimo della somma delle compressioni. Con 10 N per dito e la stessa coppia nessuna redistribuzione può sostenere più di $sqrt(15^2-3^2) approx "14,70"$ N. Il limite è raggiungibile per simmetria.

=== Dalle forze alle coppie dei giunti

In @ottimo-presa abbiamo scelto le azioni dei contatti. Come produrle con la mano? La @fig-cinque-giunti di p. 237 mostra due catene cinematiche. A sinistra compaiono i giunti 1 e 2, a destra i giunti da 3 a 5. Ogni coordinata $q_j$ ha una coppia associata $tau_j$. I punti $c_1,c_2$ collegano la cinematica delle dita a quella dell'oggetto.

#ill("cinque-giunti", 62%, [Due dita, cinque giunti e riferimenti di contatto. Fonte 03b, p. 237, Prattichizzo e Trinkle (2016).]) <fig-cinque-giunti>

La terna $N$ è fissa, $B$ ha origine in $p$ sul corpo. La freccia $bold(g)$ indica l'azione esterna nello schema. Presso $c_1$ il versore $hat(bold(n))_1$ è normale e gli altri due versori indicano le direzioni tangenti. Qui $hat(bold(t))_1$ è un versore, distinto dalla soluzione di @ottimo-presa. La prospettiva del disegno da sola non fissa il numero di componenti vincolate. Per esempio, se si sceglie un modello piano con due HF nel piano, due componenti di forza per punto danno quattro componenti di contatto. Con due HF spaziali ne servirebbero sei e cinque giunti non basterebbero per il rango di riga pieno.

Indichiamo con $q$ il numero di coordinate articolari indipendenti e con $bold(q)$ il loro vettore. La *matrice jacobiana della mano* $J in RR^(d times q)$ trasforma le velocità articolari nelle componenti di velocità dei punti delle dita coniugate alle azioni di $bold(t)$. La colonna $j$ è il moto di contatto ottenuto dando velocità unitaria al solo giunto $j$. Per un giunto rotoidale con asse unitario $bold(a)_j$ passante per $o_j$, la velocità lineare per unità di velocità angolare in un punto a valle è $bold(a)_j times (c_i-o_j)$. Per un contatto SF si proietta anche la velocità angolare lungo la normale. Per un dito su un'altra catena indipendente il contributo è nullo.

Sia $bold(nu)=(bold(u)^T,bold(omega)^T)^T$ il vettore delle velocità del corpo al polo usato in $G$. La velocità del punto dell'oggetto è $bold(u)+bold(omega) times bold(r)_i$, già comparsa in @rango-presa. Per le componenti vincolate si ottiene
$ bold(v)_"mano"=J dot(bold(q)), quad bold(v)_"oggetto"=G^T bold(nu), quad
 J dot(bold(q))=G^T bold(nu) . $ <cinematica-presa>
Nell'ultima uguaglianza si assume che i vincoli siano mantenuti. Per i blocchi locali in @blocchi-presa la trasposta ruota e seleziona automaticamente le componenti appropriate. Il prodotto scalare con $bold(t)$ dà sul lato oggetto $bold(t)^T G^T bold(nu)=(G bold(t))^T bold(nu)$, la potenza totale trasmessa al corpo.

Per ricavare le coppie della p. 235 consideriamo ora il solo lato mano. Sul dito agisce la reazione $-bold(t)$. Assumiamo equilibrio quasi statico, attuazione indipendente, trasmissioni ideali ed eventuali contributi della gravità della mano già compensati. Uguagliando la potenza virtuale degli attuatori a quella erogata dalla mano per ogni velocità di prova $bold(z) in RR^q$ si ha
$ bold(tau)^T bold(z)=bold(t)^T J bold(z)=(J^T bold(t))^T bold(z)
 quad forall bold(z) quad => quad bold(tau)=J^T bold(t) . $ <coppie-presa>
Si usa una velocità virtuale della catena con le reazioni esplicitate. Usare solo la velocità reale nulla in equilibrio darebbe l'identità $0=0$. Per i giunti rotativi i blocchi traslazionali della matrice jacobiana contengono bracci in m e i blocchi angolari rapporti adimensionali. Entrambi i contributi producono N m dopo la moltiplicazione per le azioni corrispondenti.

*Controllo di segno.* Per un giunto attorno a $+z$ e un punto a 4 cm lungo $+x$, la colonna di velocità traslazionale è diretta lungo $+y$ e vale 0,04 m per radiante. Una forza di 5 N esercitata dal dito lungo $+y$ richiede 0,20 N m positivi. A una velocità di prova di 2 rad/s il punto ha velocità 0,08 m/s. Sui due lati si ottengono rispettivamente $"0,20" dot 2$ e $5 dot "0,08"$ W, cioè 0,40 W.

=== Quale mappa è molti a uno?

Le pp. 235–236 parlano di presa completamente attuata. Il significato della possibilità di produrre distribuzioni arbitrarie va precisato. Prima si sceglie un vettore compatibile con equilibrio e contatti. Occorre poi disporre delle coppie, della configurazione, dell'aderenza e della capacità di regolazione necessarie. La sola esistenza di un prodotto $J^T bold(t)$ non garantisce di poter regolare separatamente tutte le componenti.

*Sistema minimale non degenere.* Se $q="rank"(J)=d$, sia $J$ sia $J^T$ sono invertibili. Il vettore delle coppie e quello delle azioni si determinano reciprocamente. Non c'è libertà di moto articolare che lasci invariate tutte le componenti cinematiche selezionate.

*Sistema ridondante.* Se $q>"rank"(J)=d$, il nucleo di $J$ ha dimensione $q-d$. Sommando una sua velocità a una soluzione di @cinematica-presa non si modifica il moto ai contatti all'istante considerato. Invece $J^T$ ha rango pieno per colonne. Una volta fissato $bold(t)$ le coppie della relazione statica sono determinate, e due vettori $bold(t)$ distinti non possono produrre lo stesso $bold(tau)$.

La p. 236 indica come molti a uno il verso $bold(t)(bold(tau))$ sull'intero spazio delle coppie. Per interpretarlo moltiplichiamo @coppie-presa per $J$. La matrice $J J^T$ è invertibile poiché $bold(y)^T J J^T bold(y)=norm(J^T bold(y))^2>0$ per $bold(y)!=bold(0)$. Si ricava
$ bold(t)_"st"=(J J^T)^(-1) J bold(tau), quad
 bold(tau)=J^T bold(t)_"st"+bold(tau)_0, quad J bold(tau)_0=bold(0) . $ <inversa-j>
L'ultima uguaglianza si verifica sostituendo la prima nella seconda e moltiplicando per $J$. Il primo termine è la proiezione ortogonale sull'immagine di $J^T$, come in @ls. Aggiungere una componente di $ker J$ non cambia la stima. Ma l'equazione statica della p. 235 è soddisfatta esattamente solo per $bold(tau)_0=bold(0)$. Un termine residuo richiede altre azioni o dinamica per il bilancio.

*Esempio locale.* Sia $J=[ "0,04" quad "0,02" ]$ m/rad per una componente di forza e due giunti. Per 5 N otteniamo $bold(tau)=("0,20", "0,10")^T$ N m. Il vettore $("0,02", -"0,04")^T$ N m viene annullato da $J$. Le coppie $("0,22", "0,06")^T$ N m danno ancora 5 N con @inversa-j poiché il numeratore vale 0,010 e il denominatore 0,002 in unità SI. Non esiste però una singola forza che produca entrambe quelle coppie. La prima richiederebbe 5,5 N, la seconda 3 N.

#nota("Tre nuclei da non confondere")[In $ker G$ troviamo azioni interne che non cambiano il torsore sull'oggetto. In $ker J$ troviamo velocità articolari invisibili ai contatti e, nella proiezione euclidea precedente, le componenti escluse dalla stima. Se $J$ perde rango di riga, $ker J^T$ contiene azioni di contatto diverse da zero che non richiedono coppie articolari nel modello ideale. La ricostruzione delle azioni dalle sole coppie perde unicità.]

=== Perché misurare anche il punto di contatto?

La p. 238 torna a $bold(w)=-G bold(t)$ evidenziando sia le forze e le coppie locali sia le coordinate dei punti. A parità di forza, un errore $Delta bold(r)$ sul braccio produce $Delta bold(m)=Delta bold(r) times bold(f)$. Con 10 N e uno scarto perpendicolare di 2 mm il momento cambia di 0,020 N m. Uno scarto parallelo alla forza non cambia il momento. È la stessa ambiguità incontrata alla fine del capitolo C.

A p. 243 si evidenzia di nuovo il ramo intrinseco della classificazione. Nello schema già riprodotto nella @fig-guscio un carico agisce sul rivestimento esterno, mentre il trasduttore a sei assi è montato tra il guscio e il collegamento precedente. La fotografia della mano e quella del sensore nelle pp. 226–227 e 243 mostrano due scale dello stesso problema, la presa nel suo insieme e il singolo polpastrello.

Assumendo noto il percorso del carico e compensate le altre azioni sul guscio, resta da stabilire quale punto della superficie e quale eventuale coppia locale siano compatibili con le sei letture.

== Che cosa localizza il centroide?
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 244–260 / loc. 19–35. Integrazione da Bicchi, Salisbury e Brock, Contact Sensing from Force Measurements, copia negli approfondimenti 03b, pp. 5–6 e appendice 1, pp. 21–23.")

=== Dal carico interno alla posizione esterna

La p. 245 richiede tre informazioni sul contatto, una volta scelto il modello meccanico. Dove avviene? Quale forza trasmette? Quale momento può trasmettere localmente? Nel bilancio della presa le coordinate determinano $G$ e le azioni locali formano $bold(t)$. Conoscere soltanto il prodotto $G bold(t)$ non basta a separare tutte queste incognite. L'idea della misura intrinseca del contatto (_intrinsic contact sensing_, indicata anche come _intrinsic tactile sensing_, ITS) è isolare il singolo elemento sensibile e utilizzare, oltre al torsore, la geometria nota del suo guscio.

La @fig-dito-interno di p. 246 mostra il rivestimento separato e il dispositivo assemblato. La parte esterna offre la superficie di contatto, mentre le misure sono effettuate all'interno. La cella a sei assi non fornisce direttamente una coordinata di contatto. La posizione entra però nel momento attraverso il braccio. È questa distinzione che rende compatibili le osservazioni delle pp. 245 e 247.

#ill("dito-interno", 42%, [Guscio e componenti interni del dispositivo di misura. Fonte 03b, p. 246.]) <fig-dito-interno>

Partiamo dalla @fig-braccio-its. A differenza della mensola del § 3.5, il punto di applicazione della forza è ignoto. La lunghezza $c$ si misura a partire dal sensore all'incastro. In questo disegno $p$ è il modulo del carico verso il basso, $f$ la reazione verso l'alto e $m$ il momento di reazione antiorario.

#ill("braccio-its", 43%, [Reazioni all’incastro e carico trasversale localizzato. Fonte 03b, p. 247.]) <fig-braccio-its>

Dal bilancio verticale e da quello dei momenti rispetto all'incastro,
$ f-p=0, quad m-c p=0 quad => quad p=f, quad c=m/f quad (f!=0) . $ <braccio-its>
Il rapporto fra N m e N è una lunghezza. Se il valore supera la lunghezza della barra o diventa negativo bisogna ricontrollare segni, zero, posizione del polo e ipotesi di una sola forza trasversale. Una coppia esterna ignota aggiungerebbe un termine al bilancio e renderebbe ambiguo il rapporto.

*Esempio costruito.* Con $f=8$ N e $m="0,24"$ N m si ha $c=30$ mm. Usiamo la formula di inversione con dati perturbati e sottraiamo il valore esatto,
$ Delta c=(m+Delta m)/(f+Delta f)-m/f
 =(Delta m-c Delta f)/(f+Delta f) approx (Delta m-c Delta f)/f . $ <errore-braccio>
L'ultima sostituzione richiede $abs(Delta f)<<abs(f)$. Con un errore di momento di 4 mN m e una lettura di forza esatta si sbaglia di 0,5 mm a 8 N e di 5 mm a 0,8 N. L'errore cresce avvicinandosi allo scarico. In assenza di forza e momento ogni braccio è compatibile con il modello. Se la forza è nulla e il momento diverso da zero, il modello di forza singola è incompatibile.

=== Dalla zona di contatto al torsore equivalente

Confrontiamo la @fig-prima-its e la @fig-dopo-its. Nella prima il corpo cedevole è separato dalla superficie. Nella seconda il profilo cambia e il carico passa attraverso una zona di contatto di estensione finita. Il montaggio del trasduttore fra telaio e guscio rimane lo stesso.

#ill("prima-its", 49%, [Corpo cedevole prima del contatto. Fonte 03b, p. 248.]) <fig-prima-its>
#ill("dopo-its", 49%, [Formazione di una zona di contatto. Fonte 03b, p. 249.]) <fig-dopo-its>

Da qui in poi descriviamo le azioni *sul sensore*. La normale unitaria $bold(n)$ è uscente dal sensore. Una forza che preme verso l'interno ha componente normale con segno negativo. Se la cella restituisce la reazione dell'incastro, come nello schema piano precedente, bisogna invertire coerentemente forza e momento per passare alle azioni esterne. Prima di calcolare il centroide occorre anche riportare le misure allo stesso polo $B$ e sottrarre le altre azioni note.

Indichiamo con $Delta$ la distribuzione delle trazioni, qui usata come nome dell'insieme dei carichi e non come operatore di variazione. Sia $bold(v)(bold(r))$ la forza per unità di area, in N/m², sul punto di posizione $bold(r)$ rispetto a $B$. In questa notazione di p. 256 $bold(v)$ è una trazione. In assenza di coppie distribuite indipendenti, sommando le azioni elementari sulla regione $cal(A)$ si ottengono
$ dif bold(f)=bold(v)(bold(r)) dif A, quad
 bold(f)=integral_(cal(A)) bold(v)(bold(r)) dif A, quad
 bold(m)_B=integral_(cal(A)) bold(r) times bold(v)(bold(r)) dif A . $ <trazioni-its>
È l'estensione vettoriale dell'integrazione della pressione vista nel capitolo A. Le componenti tangenziali contribuiscono sia alla risultante sia al momento. Gli integrali si sostituiscono con somme se si conoscono forze concentrate, già in newton. Anche più zone separate possono contribuire alle stesse sei componenti.

La @fig-centroide rappresenta l'operazione delle pp. 250–253. A sinistra compaiono le trazioni sull'area colorata, a destra una forza applicata nel punto $bold(c)$ e una coppia locale. La freccia centrale indica l'equivalenza meccanica delle due descrizioni.

#ill("centroide", 67%, [Riduzione delle trazioni alla forza e alla torsione nel centroide. Fonte 03b, p. 251.]) <fig-centroide>

Sia $S$ il profilo indeformato regolare, con normale uscente definita in ogni punto considerato. Il *centroide di contatto* è un punto $bold(c)$ su $S$ in cui il sistema equivalente è formato soltanto da una forza $bold(p)$ diretta verso l'interno e da una coppia $bold(q)$ parallela alla normale locale. La coppia è ciò che resta del momento dopo avere sottratto il contributo del braccio. Scriviamo
$ bold(p)=bold(f), quad bold(q)=bold(m)_B-bold(c) times bold(p)
 =lambda bold(n)(bold(c)), quad bold(p)^T bold(n)(bold(c))<0 . $ <riduzione-its>
Il coefficiente $lambda$ è una torsione con segno, in N m. Il modulo della coppia è $abs(lambda)$. Per leggere i simboli $p_n,p_t$ in figura si può usare $p_n=-bold(n)^T bold(p)>0$ come modulo della compressione e $bold(p)_t=bold(p)+p_n bold(n)$ come forza tangenziale. Si verifica subito che $bold(n)^T bold(p)_t=0$. Questa scelta positiva per la compressione va distinta dalla componente firmata $bold(n)^T bold(p)$.

Per una vera forza puntuale su una superficie nota, il punto fisico soddisfa la definizione con $bold(q)=bold(0)$. Per una regione finita la descrizione conserva forza e momento, ma non forma, numero delle zone o profilo di pressione. In particolare il punto equivalente può cadere fra due zone disgiunte. Le pp. 254–255 introducono perciò la questione della *localizzazione*. In quali condizioni il punto equivalente è rappresentativo della zona effettivamente toccata?

=== Superficie piana e inviluppo convesso

Nella @fig-piano-its l'area tratteggiata $C$ è l'insieme dei punti caricati sul piano $P$. La forma può essere non convessa. La retta $rho$ ne tocca il bordo lasciando il resto dell'insieme in un medesimo semipiano. È una retta di supporto. Per capire dove può cadere $bold(c)$, ricaviamone direttamente le coordinate.

#ill("piano-its", 59%, [Distribuzione sul piano, retta di supporto e centroide. Fonte 03b, p. 256.]) <fig-piano-its>

Scegliamo il polo sul piano, che diventa $z=0$, con normale uscente $bold(e)_z$. Per $bold(r)=(x,y,0)^T$ scriviamo $bold(v)=(v_x,v_y,-h)^T$, dove $h>=0$ è la pressione normale e $H=integral_C h dif A>0$ il suo integrale in newton. Sviluppiamo il prodotto vettoriale elementare,
$ bold(r) times bold(v)=vec(-y h,x h,x v_y-y v_x), quad
 m_x=-integral_C y h dif A, quad m_y=integral_C x h dif A . $ <momenti-piano>
Nel sistema equivalente $bold(c)=(c_x,c_y,0)^T$ e $p_z=-H$. La coppia $bold(q)$ non ha componenti lungo $x,y$. Confrontando i primi due momenti abbiamo $m_x=-H c_y$ e $m_y=H c_x$. Rimane da determinare la torsione lungo $z$,
$ c_x=(integral_C x h dif A)/H, quad c_y=(integral_C y h dif A)/H, quad
 lambda=m_z-(c_x p_y-c_y p_x) . $ <centroide-piano>
Sul piano le trazioni tangenziali possono modificare la torsione senza spostare il centroide se la pressione rimane invariata. Il punto coincide con il centro di pressione. Coincide con il baricentro geometrico nel caso di pressione uniforme, mentre in generale i pesi dipendono dal carico.

*Dimostrazione della proprietà di p. 256.* Per forze discrete con compressioni $H_i>=0$ la formula diventa $bold(c)=sum_i alpha_i bold(r)_i$ con $alpha_i=H_i/(sum_j H_j)$ e $sum_i alpha_i=1$. È una combinazione convessa. Nel continuo consideriamo qualsiasi retta di supporto $rho$ e scegliamo la sua normale nel piano $bold(a)$ in modo che $bold(a)^T bold(r)<=b$ in tutto $C$. Moltiplicando per $h>=0$ e integrando,
$ bold(a)^T bold(c)=1/H integral_C (bold(a)^T bold(r)) h dif A
 <=b/H integral_C h dif A=b . $ <supporto-its>
Il centroide appartiene al semipiano contenente i punti caricati. Per una zona chiusa e limitata, intersecando tutti questi semipiani si ottiene l'inviluppo convesso $"conv"(C)$, il più piccolo insieme convesso contenente $C$. È la versione analitica della prova per momenti rispetto alla retta di supporto nell'appendice 1 del lavoro di Bicchi, Salisbury e Brock. Le forze tangenziali hanno momento normale al piano e quindi non contribuiscono al momento lungo $rho$.

*Due zone di carico.* Applichiamo compressioni di 2 e 6 N nei punti $x=0$ e $x=40$ mm, entrambi con $y=0$. La risultante normale ha modulo 8 N e $m_y=240$ N mm. Il centroide è a 30 mm, dove potrebbe non esserci alcun contatto. Se aggiungiamo rispettivamente 1 N e −1 N lungo $y$, la risultante non cambia, ma $m_z=-40$ N mm. Essendo nulla la risultante tangenziale, la coppia locale è −40 N mm. La riduzione a una sola forza perderebbe questo effetto.

*Perché escludere l'adesione?* Se la prima forza tira con 2 N e la seconda continua a comprimere con 6 N, la compressione netta è 4 N e il momento lungo $y$ resta 240 N mm. Si otterrebbe $c_x=60$ mm, esterno all'intervallo. Il passaggio che non vale più in @supporto-its è la moltiplicazione della disuguaglianza per una funzione ovunque non negativa.

=== Dal piano interno alla superficie convessa

Nella @fig-sezione-its il piano $P$ taglia il volume delimitato dalla superficie convessa $S$. La distribuzione agisce su punti del piano interni al volume. Il punto $bold(c)'$ rappresenta il centroide calcolato sul piano, $bold(c)$ quello calcolato sulla superficie. La stessa forza $bold(p)$ compare nelle due descrizioni, mentre cambiano braccio e coppia locale.

#ill("sezione-its", 53%, [Centroide planare interno e centroide sul profilo nominale. Fonte 03b, pp. 257–258.]) <fig-sezione-its>

Scegliamo $P(bold(r))=(bold(n)')^T (bold(r)-bold(c)')$, con $bold(n)'$ unitaria orientata verso il semispazio positivo. Richiediamo $(bold(n)')^T bold(v)(bold(r))<0$ in ogni punto caricato. Per integrazione $(bold(n)')^T bold(p)<0$. La proprietà precedente assicura che $bold(c)'$ rimanga interno perché il volume è convesso. Supponiamo che esista il centroide su $S$ e poniamo $bold(n)=bold(n)(bold(c))$. Per definizione $bold(n)^T bold(p)<0$.

*Derivazione dall'appendice 1, pp. 21–22.* La freccia $bold(e)=bold(c)-bold(c)'$ è diretta dal centroide interno verso la superficie. Il piano tangente in $bold(c)$ è di supporto. Il punto strettamente interno $bold(c)'$ è dalla parte opposta alla normale uscente, cioè $bold(n)^T (bold(c)'-bold(c))<0$. Dunque $bold(e)^T bold(n)>0$. Trasportiamo il momento equivalente al punto $bold(c)'$,
$ bold(q)'=bold(q)+bold(e) times bold(p), quad
 xi' bold(n)'=xi bold(n)+bold(e) times bold(p) . $ <trasporto-centroide>
Qui $xi$ e $xi'$ sono le torsioni con segno nei due punti. Poiché il prodotto vettoriale è perpendicolare sia alla forza sia allo spostamento, moltiplicando prima per $bold(p)^T$ e poi per $bold(e)^T$ ricaviamo
$ xi' bold(p)^T bold(n)'=xi bold(p)^T bold(n), quad
 xi' bold(e)^T bold(n)'=xi bold(e)^T bold(n) . $ <segni-centroide>

- *Torsione non nulla.* I due prodotti con la forza sono negativi, quindi $xi$ e $xi'$ hanno lo stesso segno. Dalla seconda equazione $bold(e)^T bold(n)'=(xi/xi') bold(e)^T bold(n)>0$.
- *Torsione nulla.* Dalla prima equazione entrambe le torsioni sono nulle. Allora $bold(e) times bold(p)=bold(0)$ e $bold(e)=zeta bold(p)$. Poiché $bold(e)^T bold(n)>0$ e $bold(p)^T bold(n)<0$, deve essere $zeta<0$. Ne segue $bold(e)^T bold(n)'=zeta bold(p)^T bold(n)'>0$.

In entrambi i casi $P(bold(c))>0$. Il risultato delle pp. 257–258 localizza il centroide nominale nel semispazio dal quale proviene la compressione. Non stabilisce che $bold(c)$ sia la proiezione ortogonale di $bold(c)'$, né quantifica da solo l'errore in millimetri. Una superficie cedevole schiacciata contro un piano può infatti avere una geometria reale sconosciuta pur rimanendo interna al profilo nominale.

=== Contatti su una pelle deformata

La @fig-pelle-its mostra il passo ulteriore della p. 259. La curva ondulata è il profilo deformato. I punti effettivi non sono più complanari. Le linee tratteggiate prolungano le trazioni lungo le rispettive rette d'azione fino al piano separatore. Il profilo convesso indeformato permette di calcolare un centroide anche quando manca la mappa della deformazione.

#ill("pelle-its", 58%, [Proiezione lungo le trazioni di una zona deformata. Schema di 03b, p. 259, dalla figura 2 di Bicchi et al., approfondimenti 03b, p. 29.]) <fig-pelle-its>

Scegliamo il piano $P(bold(r))=(bold(n)')^T (bold(r)-bold(r)_0)=0$ con tutti i punti caricati dalla parte positiva. Per una forza elementare non nulla di direzione unitaria $bold(u)$ con $(bold(n)')^T bold(u)<0$ cerchiamo il punto proiettato $bold(r)'=bold(r)+s bold(u)$. Imponendo che appartenga al piano troviamo
$ s=-P(bold(r))/((bold(n)')^T bold(u)), quad
 bold(r)' times dif bold(f)=bold(r) times dif bold(f)+s bold(u) times dif bold(f)
 =bold(r) times dif bold(f) . $ <proiezione-pelle>
La distanza $s$ è positiva. L'ultimo termine si annulla perché lo spostamento è parallelo alla forza. Si trasferisce ogni forza elementare con la sua intensità originale. Se si volesse esprimere la nuova distribuzione per unità di area proiettata occorrerebbe tener conto anche della variazione di area.

Se tutte le intersezioni cadono all'interno del volume nominale, siamo tornati al piano interno della dimostrazione precedente. Forza e momento totali sono gli stessi e il centroide si trova dal lato dei contatti. L'appendice 1 suggerisce di scegliere, tra i piani che rispettano le ipotesi, quello che isola la porzione più piccola possibile di superficie contenente i punti caricati. Per una trazione parallela al piano il denominatore si annulla. Per una trazione quasi parallela l'intersezione può cadere lontano, anche fuori dal sensore.

=== Come l'attrito modifica la garanzia geometrica

Finora abbiamo seguito una trazione assegnata. Se conosciamo solo il coefficiente di Coulomb, a ogni punto corrisponde l'intero cono della @fig-cono-hf orientato verso l'interno del sensore. Per garantire il risultato per *tutte* le direzioni consentite, le intersezioni delle semirette ammissibili con il piano devono restare interne al volume. Nella @fig-attrito-its il disegno superiore mostra i coni e la sezione della sfera. In basso il sensore è incastrato fra due pareti.

#ill("attrito-its", 40%, [Regione sferica e angolo fra due pareti. Fonte 03b, p. 260.]) <fig-attrito-its>

Poniamo $phi=arctan mu$. Nella costruzione ideale di una sfera poco deformabile, $theta$ è l'apertura angolare complessiva della calotta di contatto vista dal centro, non la sua semiapertura. Ricostruiamo il criterio geometrico di p. 260 nel limite sferico. Dal punto di contatto $A$ prolunghiamo una direzione che forma un angolo $psi<=phi$ con la normale entrante fino alla seconda intersezione $B$ con la sfera. I due raggi e la corda formano un triangolo isoscele con angoli alla base $psi$ e quindi angolo al centro $pi-2 psi$. Nel caso radiale si ottiene un diametro per continuità.

Due punti della calotta non possono distare angolarmente più di $theta$. Se $theta<pi-2 phi$, l'altro estremo della corda è fuori dalla calotta per ogni direzione ammessa. Si può scegliere un piano di taglio che racchiuda i contatti in una calotta appena più ampia, ancora sotto la soglia. Ogni corda attraversa il piano prima di uscire dalla sfera. In presenza di deformazioni apprezzabili questa costruzione ideale va sostituita dal controllo effettivo delle intersezioni.

Per una sezione circolare tangente alle due pareti di un angolo interno $alpha$, i raggi ai punti di contatto sono perpendicolari alle pareti. Il quadrilatero formato dal vertice dell'angolo, dai punti di tangenza e dal centro ha due angoli retti. Ne segue $theta=pi-alpha$, da cui
$ theta<pi-2 phi, quad phi=arctan mu, quad
 pi-alpha<pi-2 phi quad <=> quad alpha>2 phi . $ <angolo-its>
Questo è il caso sferico o cilindrico di p. 260 nella sezione che contiene le due normali. Con $mu="0,5"$ si ha $2 phi approx "53,13" degree$ e $theta<"126,87" degree$. Una gola di $60 degree$ soddisfa il criterio. Portando $mu$ a 1 la soglia per $alpha$ sale a $90 degree$. Nella stessa gola non si può più dare la garanzia per tutto il cono.

Aumentare l'attrito aiuta la presa del § 4.1 perché rende disponibili più azioni tangenziali. Proprio la maggiore libertà di direzione rende più esigente il controllo della localizzazione. Se la disuguaglianza fallisce si perde una condizione sufficiente. Una distribuzione particolare può ancora dare un centroide rappresentativo. Rimane da capire quando le misure consentano di calcolarne uno e se sia l'unico.

== Equazioni, esistenza e unicità
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 261–279 / loc. 36–54. Confronto con Bicchi et al., approfondimenti 03b, pp. 6–8, appendice 2 pp. 23–24 e figure 11–12.")

=== Dalle sei misure al sistema di contatto

Come si usa la forma nota di un ditale per interpretare sei canali di misura? Nella @fig-riferimento-its la terna con origine $B$ è solidale al trasduttore. I tre canali $F_x,F_y,F_z$ misurano le componenti della risultante $bold(f)$ in N. Le frecce curve $T_x,T_y,T_z$ identificano le componenti del momento $bold(m)$ in N m rispetto allo stesso polo. Assumiamo di avere già rimosso gli altri carichi noti e di aver ricondotto i segni alle azioni *sul sensore*. Se il sistema restituisce la reazione del supporto in equilibrio, si devono cambiare entrambi i segni.

#ill("riferimento-its", 51%, [Terna di misura e superficie esterna del ditale. Fonte 03b, p. 261.]) <fig-riferimento-its>

Un punto generico ha vettore posizione $bold(r)$ rispetto a $B$. Scegliamo una funzione scalare $S$ di classe $C^1$, negativa all'interno del corpo. La superficie è il livello zero. Per una curva $bold(r)(t)$ tracciata sulla superficie, derivare l'identità $S(bold(r)(t))=0$ dà $nabla S^T dot(bold(r))=0$. Ogni velocità tangente è dunque ortogonale al gradiente. Nei punti regolari il versore uscente è
$ S(bold(r))=0, quad bold(n)(bold(r))=(nabla S(bold(r)))/norm(nabla S(bold(r))), quad nabla S(bold(r))!=0 . $ <normale-its>

La continuità delle derivate da sola non esclude un gradiente nullo. Per esempio $S^3$ descrive lo stesso livello zero di $S$ ma ha gradiente $3 S^2 nabla S$ nullo su tutta la superficie. In corrispondenza di uno spigolo reale, invece, è la stessa normale geometrica a non essere univoca.

Le pp. 262–265 chiedono di trovare la posizione $bold(c)$ del centroide e il sistema equivalente $bold(p),bold(q)$ applicato in quel punto. Nella @fig-bilancio-its si seguano le due frecce rettilinee parallele. Rappresentano la stessa forza. Le due frecce curve hanno significati diversi perché fra i poli c'è il vettore $bold(c)$.

#ill("bilancio-its", 55%, [Momento al polo B e coppia locale nel centroide. Fonte 03b, p. 263.]) <fig-bilancio-its>

Per un contatto SF la coppia locale è normale. Riprendiamo @riduzione-its chiamando $xi$ la torsione firmata $lambda$ del § 4.2 e introduciamo il moltiplicatore $K$ delle slide. Con $bold(n)=bold(n)(bold(c))$ le quattro relazioni delle pp. 266–268 sono
$ S(bold(c)) &= 0, quad & bold(f) &= bold(p), \
 bold(m) &= bold(q)+bold(c) times bold(p), quad & bold(q) &= xi bold(n)=K/2 nabla S(bold(c)) . $ <its>
A queste uguaglianze si aggiunge il filtro di compressione stretta $bold(p)^T bold(n)<0$. Resta possibile una componente tangenziale. La condizione di normalità riguarda soltanto $bold(q)$, che può anche annullarsi o cambiare verso.

*Perché il fattore un mezzo?* Con una forma quadratica compare un 2 nel gradiente. Il fattore lo cancella. Dalla normalizzazione di @normale-its segue $xi=K norm(nabla S)/2$. Se $S$ ha dimensione di lunghezza al quadrato, il gradiente ha dimensione di lunghezza, $K$ è in N e $xi$ in N m. Sostituendo $S$ con $a S$ per $a>0$ il parametro diventa $K/a$ e la torsione resta uguale. Per confrontare due implementazioni conviene perciò confrontare le coppie.

=== Quante incognite rimangono?

Le coordinate di $bold(c)$, le componenti di $bold(p)$ e $bold(q)$ e lo scalare $K$ danno $3+3+3+1=10$ incognite. Anche le equazioni scalari sono dieci, una geometrica e tre terne. $xi$ è soltanto un altro modo di rappresentare la stessa incognita scalare. Le frecce della p. 267 suggeriscono di sostituire la seconda e la quarta relazione nella terza. Risultano quattro equazioni nelle tre coordinate e in $K$,
$ bold(g)_m=K/2 nabla S(bold(c))+bold(c) times bold(f)-bold(m)=bold(0),
 quad S(bold(c))=0 . $ <ridotto-its>
Il sistema è generalmente non lineare. Il solo conteggio non prova che ammetta una soluzione o che la soluzione sia unica. Per un punto di prova si calcola $bold(q)=bold(m)-bold(c) times bold(f)$. Se resta una componente di $bold(q)$ nel piano tangente, il punto non è un centroide SF.

Un controllo particolarmente utile si ottiene moltiplicando il bilancio di momento per $bold(f)^T$. Il prodotto misto con due vettori uguali è nullo e si trova
$ u=bold(f)^T bold(m)=bold(f)^T bold(q)=xi bold(f)^T bold(n),
 quad xi=u/(bold(f)^T bold(n)) . $ <invariante-its>
Spostando il polo di $bold(d)$ il momento cambia di $-bold(d) times bold(f)$ e $u$ resta invariato. Si misura in N² m. Per una soluzione compressiva $u=0$ equivale a torsione nulla, mentre per $u!=0$ il segno della torsione è opposto a quello di $u$. Per conoscerne il valore serve anche la normale. Un carico quasi tangente rende la divisione delicata.

=== Esistenza e compatibilità fisica

La p. 269 garantisce l'esistenza se i dati derivano da azioni che ammettono la riduzione SF sulla superficie assegnata. Si può costruire una misura compatibile scegliendo prima il contatto, poi le azioni locali e infine calcolando il torsore. Inversamente, dati sei numeri arbitrari, anche una superficie perfettamente regolare e convessa può non offrire alcun punto ammissibile.

*Esempio svolto, dati compatibili.* Su una sfera di raggio 10 mm centrata in $B$ prendiamo il polo superiore $bold(c)=(0,0,10)^T$ mm. La normale è $bold(n)=(0,0,1)^T$. Siano $bold(f)=(2,0,-4)^T$ N e $xi=3$ N mm. Allora
$ bold(c) times bold(f)=(0,20,0)^T "N mm", quad
 bold(m)=(0,20,3)^T "N mm", quad u=-12 thin "N"^2 "mm" . $ <prova-its>
Il rapporto fra componente tangenziale e compressione è $2/4="0,5"$. Per aderire serve almeno questo coefficiente di Coulomb. La capacità torsionale va verificata separatamente con il modello dell'area di contatto. Dai dati si ricava $xi=(-12)/(-4)=3$ N mm una volta nota la normale. Leggere il modulo di $bold(m)$ come torsione darebbe invece circa $"20,22"$ N mm.

*Esempio svolto, nessuna soluzione.* Manteniamo il raggio e prendiamo $bold(f)=(0,0,-4)^T$ N e $bold(m)=(0,60,0)^T$ N mm. Il prodotto $u$ è nullo. Per @invariante-its la coppia locale deve annullarsi. Scrivendo $bold(c)=(x,y,z)^T$ in mm, il momento in N mm è $(-4 y,4 x,0)^T$. Servirebbero $y=0$ e $x=15$ mm, impossibile sulla sfera. Con 40 N mm al posto di 60 si avrebbe $x=10$ mm e $z=0$, cioè tangenza. Con 32 N mm si ottengono $x=8$ mm e $z=plus.minus 6$ mm. Solo $z=6$ mm dà $bold(f)^T bold(n)=-"2,4"$ N. L'altro punto richiederebbe trazione. Se il modello impone anche l'aderenza, la componente tangenziale di $"3,2"$ N richiede $mu>=4/3$.

=== Unicità su un corpo convesso

La proposizione delle pp. 270–271 riguarda una *garanzia per tutte le misure compatibili*. Per la frontiera completa e regolare di un corpo chiuso e limitato, con il solo vincolo di compressione sul verso della forza, questa garanzia vale se e solo se il corpo è convesso. L'unicità riguarda il centroide e le azioni equivalenti. Non si può risalire da queste alla mappa delle pressioni.

Dimostriamo la sufficienza per assurdo. Nella @fig-corda le posizioni rossa e azzurra corrispondono a due candidati distinti con gli stessi dati. Le forze sono uguali per @its. I momenti locali possono essere diversi. Seguiamo la freccia verde delle pp. 272–275 e poniamo $bold(e)=bold(c)'-bold(c)$, con verso opposto a quello adottato nel confronto fra piano e superficie del § 4.2.

#ill("corda", 39%, [Corda orientata e normali uscenti nella prova di unicità. Fonte 03b, p. 274.]) <fig-corda>

Per convessità il corpo sta nel semispazio interno rispetto a ogni piano tangente. Il punto $bold(c)'$ è perciò dalla parte interna rispetto al piano in $bold(c)$ o sul piano stesso. Scambiando i punti cambia il verso della corda. Ne segue
$ (bold(c)'-bold(c))^T bold(n)<=0, quad
 (bold(c)-bold(c)')^T bold(n)'<=0 quad =>
 quad bold(e)^T bold(n)<=0<=bold(e)^T bold(n)' . $ <supporti-its>
Le disuguaglianze strette di p. 274 valgono nella geometria disegnata, dove la corda entra nell'interno del corpo. Manteniamo l'uguaglianza per includere superfici con segmenti rettilinei.

Sottraiamo le due espressioni del momento in $B$ e riportiamo il termine di braccio a destra,
$ bold(q)-bold(q)'=bold(c)' times bold(p)-bold(c) times bold(p)
 =bold(e) times bold(p) quad =>
 quad xi bold(n)=xi' bold(n)'+bold(e) times bold(p) . $ <corda-its>
Il prodotto vettoriale è ortogonale a entrambi i fattori. Proiettando prima su $bold(p)$ e poi su $bold(e)$ si ottengono le due identità delle pp. 276–277,
$ xi bold(p)^T bold(n)=xi' bold(p)^T bold(n)', quad
 xi bold(e)^T bold(n)=xi' bold(e)^T bold(n)' . $ <unicita>
Le due proiezioni della forza sulle normali sono strettamente negative. Dalla prima uguaglianza segue che o le torsioni sono entrambe nulle oppure hanno lo stesso segno. Esaminiamo i casi.

+ *Torsioni nulle.* Da @corda-its si ha $bold(e) times bold(p)=bold(0)$. Per punti distinti la corda è parallela alla forza. Se $bold(e)=t bold(p)$ con $t>0$, entrambi i prodotti in @supporti-its sono negativi. Se $t<0$ sono entrambi positivi. Entrambi i casi sono impossibili. Geometricamente, lungo la retta d'azione solo l'ingresso è compressivo.
+ *Torsioni concordi e non nulle.* Dalla seconda identità di @unicita si avrebbe $bold(e)^T bold(n)=(xi'/xi) bold(e)^T bold(n)'$ con rapporto positivo. Per @supporti-its questo richiede che entrambi i prodotti siano nulli. Sulla superficie strettamente convessa della figura si è già ottenuta una contraddizione.
+ *Corda tangente ai due estremi.* Il piano di supporto in $bold(c)$ contiene anche $bold(c)'$. È quindi di supporto anche lì. La regolarità rende unica la normale uscente, perciò $bold(n)'=bold(n)$. Dalla prima di @unicita segue $xi'=xi$ e da @corda-its la corda dovrebbe essere parallela alla forza. Una corda tangente non nulla non può essere parallela a una forza con componente normale strettamente negativa.

Resta $bold(e)=bold(0)$. Fissato il punto, anche $bold(p)$ e $bold(q)$ sono determinati da @its. Il ragionamento sul piano spiega anche il ruolo della compressione nella formula del centro di pressione.

=== Perché una rientranza può rendere indistinguibili due contatti

Per la necessità la p. 278 cerca due punti per i quali la stessa direzione sia entrante. Se il corpo non è convesso, esiste un segmento con estremi interni che attraversa una parte esterna. Infatti si possono approssimare gli estremi di un segmento che viola la convessità con punti interni, conservando un punto nel tratto aperto esterno. Prolungando la retta, si incontrano almeno due tratti interni separati. Basta considerare attraversamenti trasversali.

*Giustificazione geometrica.* Si può spostare di poco la retta parallelamente mantenendo i tre passaggi interno, esterno, interno. Le posizioni delle rette tangenti sono i valori critici della proiezione della superficie sul piano ortogonale alla retta. Vediamo perché occupano area nulla. In una carta regolare della superficie, dividiamo un rettangolo compatto di parametri in quadrati di lato $h$. In ogni quadrato che contiene una tangenza, la derivata della proiezione rispetto ai due parametri ha rango al più uno nel punto di tangenza. Infatti la direzione della retta è tangente e viene annullata dalla proiezione. La parte lineare manda quindi quel quadrato in un segmento lungo al più $C h$, con $C$ indipendente dal quadrato. Per continuità uniforme della derivata, lo scarto dalla parte affine è al più $epsilon(h) h$, con $epsilon(h) arrow.r 0$ per $h arrow.r 0$.

L'immagine del quadrato sta in una striscia attorno al segmento di area al più $(C+2 epsilon(h)) 2 epsilon(h) h^2$. I quadrati sono al più una costante per $1/h^2$. L'area totale così coperta tende a zero. Basta un numero finito di queste carte ristrette per coprire la frontiera compatta. Quindi i valori critici non riempiono alcun disco e si può evitare la tangenza con uno spostamento arbitrariamente piccolo. Questa ricostruzione esplicita il passaggio dalla figura a una frontiera regolare completa.

Orientiamo la retta e prendiamo due ingressi successivi $bold(c),bold(c)'$. Come nella @fig-rientranza-its poniamo $bold(e)=bold(c)'-bold(c)$. Per $a>0$ scegliamo una forza $bold(p)=a bold(e)$ e torsioni nulle. Allora
$ bold(e)^T bold(n)<0, quad bold(e)^T bold(n)'<0, quad
 bold(m)'-bold(m)=bold(e) times (a bold(e))=bold(0) . $ <doppio-its>
La forza è compressiva in entrambi i punti e la cella restituisce lo stesso torsore. È sufficiente una misura ambigua a far cadere la garanzia. Un'altra retta potrebbe incontrare il medesimo corpo in un solo tratto.

#ill("rientranza-its", 58%, [Retta con quattro intersezioni. Fonte 03b, p. 278. Per il verso delle azioni si veda il controllo nel testo.]) <fig-rientranza-its>

#nota("Controllo dei versi")[Nella riproduzione di p. 278 la freccia indicata con $bold(p)$ punta a destra, come le componenti orizzontali delle normali. In quel verso i due contatti marcati sarebbero uscenti. Le disuguaglianze di p. 278 e la relazione (24) nell'appendice 2 di Bicchi et al. richiedono di percorrere la retta da $bold(c)$ a $bold(c)'$, dunque verso sinistra. Il punto a sinistra è disegnato leggermente fuori dal profilo. Va inteso sull'intersezione con il fianco della rientranza.]

*Verifica numerica indipendente.* Consideriamo un toro con raggio maggiore 15 mm e raggio della sezione 5 mm. Scegliamo un asse di simmetria parallelo a $z$ e centro $(0,3,0)^T$ mm. La retta $y=3$, $z=0$ attraversa due intervalli pieni, da $-20$ a $-10$ e da $10$ a $20$ mm. Percorrendola da destra a sinistra, gli ingressi hanno $x=20$ e $x=-10$ mm. Le normali uscenti sono entrambe $(1,0,0)^T$.

Poniamo $bold(p)=(-2,0,0)^T$ N e $bold(q)=bold(0)$. La compressione è 2 N in entrambi i casi. Il prodotto $(x,3,0)^T times (-2,0,0)^T$ dà $(0,0,6)^T$ N mm indipendentemente da $x$. I due punti distano 30 mm e restano indistinguibili anche per una misura ideale. L'accessibilità della cavità da parte di uno specifico oggetto potrebbe escludere uno dei punti. Sarebbe un'informazione geometrica aggiuntiva.

La distinzione della p. 279 ha una conseguenza operativa. Prima si cercano i candidati, poi si controllano la superficie, il bilancio di momento e la compressione. Su un corpo convesso, se un candidato supera i controlli, la ricerca di un secondo centroide è superflua. Resta da costruire un metodo per ottenere il primo.

== Soluzione analitica sull’ellissoide
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 280-291 / loc. 55-66")

Si scelgano assi principali, origine nel centro e $A="diag"(1/alpha,1/beta,1/gamma)$ positiva definita. Con $R>0$ i semiassi sono $R alpha,R beta,R gamma$. A p. 283 i tre coefficienti diagonali sono positivi e al più unitari, una scelta che si può ottenere riscalando insieme $A$ e $R$. La sfera ha $A=I$. Mandare un semiasse all’infinito porta a un cilindro, due a un limite piano per ciascun ramo. In tali limiti non si può usare l’inversa di $A$.
$ S(c)=c^T A^2 c-R^2, quad Gamma=K A^2-S(f), quad Gamma c=m, quad det Gamma=K(K^2 D^2+norm(A f)^2). $ <ellisse>
Qui $D=det A$ e $S(f)$ nella matrice indica il prodotto vettoriale di @polo. Infatti $nabla S=2 A^2 c$ e $c times f=-S(f)c$. Per $u=f^T m!=0$ la torsione è non nulla. Invertendo il sistema di p. 287,
$ c=(K^2 D^2 A^(-2)m+K (A^2 f) times m+u f)/(K(K^2 D^2+norm(A f)^2)). $ <centro>
Si impone ora $norm(A c)^2=R^2$. Il termine trasversale è ortogonale agli altri due dopo la trasformazione, poiché $A(A^2 f times m)=D (A f times A^(-1)m)$. Perciò il suo quadrato vale $D^2(norm(A f)^2 norm(A^(-1)m)^2-u^2)$. Espandendo e semplificando il fattore comune si trova
$ D^2 R^2 K^4-sigma K^2-u^2=0, quad sigma=D^2 norm(A^(-1)m)^2-R^2 norm(A f)^2 . $ <biquad>
Le due soluzioni in $K^2$ hanno prodotto negativo. Si tiene quella positiva. Da $u=f^T q=K f^T A^2 c$ e compressione, $K$ ha segno opposto a $u$.
$ K=(-"sign"(u))/(sqrt(2) R D) sqrt(sigma+sqrt(sigma^2+4D^2 R^2 u^2)), quad n=(A^2 c)/norm(A^2 c). $ <radice>
Per $u=0$ e compressione stretta $K=0$. @centro diventa singolare. Prendendo $f times m=f times (c times f)$ si ricava la componente di $c$ ortogonale a $f$. Il resto è lungo la retta d’azione.
$ c=c_0+t f, quad c_0=(f times m)/norm(f)^2, quad norm(A f)^2 t^2+2 c_0^T A^2 f t+norm(A c_0)^2-R^2=0 . $ <asse>
Una radice reale non basta. Si sceglie l’intersezione entrante, con $f^T n<0$. Una tangenza non soddisfa la disuguaglianza stretta. La forza nulla non definisce l’asse.
== Soluzione iterativa e dispositivi
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 292-320 / loc. 67-95")

Per una superficie differenziabile generica si cercano gli zeri del residuo $g(x)$ con $x=(c_1,c_2,c_3,K/2)^T$. Le prime tre righe sono $x_4 nabla S+c times f-m$, la quarta è $S(c)$. La p. 294 discute Newton–Raphson, costo e cattivo condizionamento per piccole torsioni, e propone il rilassamento. La convergenza è locale e dipende da inizializzazione e passo. Va controllata anche l’ammissibilità fisica.
*Derivazione ricostruita.* Per distinguere i due metodi di p. 294, indichiamo con $J_g$ la matrice delle derivate delle quattro equazioni rispetto alle quattro incognite. Troncando Taylor a $g(x+d) approx g(x)+J_g(x)d$ si può imporre l’annullamento del modello lineare oppure cercare una direzione che riduca il costo $L=g^T g/2$.
$ J_g d_"N"=-g, quad nabla L=J_g^T g, quad d_"G"=-eta J_g^T g . $ <newton>
Il primo sistema determina un passo unico se $J_g$ è invertibile. Per il secondo, $nabla L^T d_"G"=-eta norm(J_g^T g)^2$ è negativo se $eta>0$ e il gradiente è diverso da zero. Questo vale al primo ordine. Un passo finito troppo grande può far crescere il costo. Le tre equazioni di momento e quella geometrica hanno scale diverse. La fonte non fissa una normalizzazione comune, né una regola universale per il passo.
#nota("Controllo dei segni")[A p. 293 la terza riga scalare appare come $x_4 partial S/partial x_3-f_1 x_2+f_2 x_1-m_3$. È proprio la componente $z$ del prodotto $c times f$. Nella formulazione deformabile di p. 326 il moltiplicatore del gradiente è scritto $K$ invece di $K/2$. Il fattore va assorbito nella definizione del parametro.]

Il Tactile Toolbox di p. 296 acquisisce un sensore a sei assi, visualizza il contatto e contempla stime di attrito statico lineare e torsionale. Per l’interfaccia 46 × 46 mm di p. 300, i punti nominali e ricostruiti sono confrontati nel piano $x,y$ in mm. In ordine da 1 a 8 le distanze medie in mm sono 1,06, 0,86, 0,72, 1,17, 0,81, 0,83, 0,77 e 0,88. Le deviazioni standard sono 0,21, 0,13, 0,16, 0,01, 0,056, 0,083, 0,042 e 0,14 mm. Sono dati delle slide.

Il manipolando strumentato usa 3+1 sensori e compensa gli offset al variare della posa per studiare prese con superfici di diversa rigidezza. Nel ditale ThimbleSense il carico passa dal supporto esterno al sensore e a quello interno. L’intercapedine da 1 mm evita un percorso meccanico parallelo. La p. 306 indica 9,1 g per il solo sensore. La p. 307 riporta ATI Nano 17, 35 N, 250 N mm e 22 g complessivi, con pareti da 1 e 0,5 mm. Il disegno quota 42, 22 e 21 mm e indica Al 7075. I LED permettono il tracciamento. Gli esempi includono palla, uovo e bottiglia. Sulla Pisa/IIT SoftHand stringere indiscriminatamente rischia di rompere un oggetto fragile. Il controllo riflesso richiede informazione sullo scorrimento. Exosense introduce un esoscheletro passivo per ridurre la dipendenza dalla cattura ottica della posa.
== Come cambia la stima su una superficie morbida?
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 321-333 / loc. 96-108")

Un dito che si deforma molto può perdere localmente la convessità. Un centroide sul profilo indeformato può ancora localizzare la zona nelle ipotesi precedenti ma non riproduce automaticamente la nuova geometria. Le slide parametrizzano la deformazione con $Delta d=(Delta d_x,Delta d_y,Delta d_z)^T$ e una legge $f=h(Delta d)$. Chiamati $a_i$ i semiassi iniziali, si sostituiscono $a_i-Delta d_i$ purché positivi.
$ S'(c;Delta d)=sum_(i=1)^3 c_i^2/(a_i-Delta d_i)^2-1=0, quad (f-h(Delta d))^T n=0 . $ <morbida>
Con $A'="diag"(1/(a_1-Delta d_1),1/(a_2-Delta d_2),1/(a_3-Delta d_3))$ si recupera @ellisse con scala unitaria. Si può risolvere sul profilo scalato oppure minimizzare i residui di momento, superficie e proiezione normale con Levenberg–Marquardt. Il metodo ibrido usa la soluzione chiusa per inizializzare il secondo. Le cinque righe mostrate a p. 326 con sette componenti di stato non specificano da sole come vincolare tutte le deformazioni. Occorre chiarire la parametrizzazione effettiva.

Si confrontino le due leggi sulla stessa prova. I punti neri sono i dati, il blu indica la retta e il rosso la parabola. La retta sovrastima la forza nel tratto iniziale e la sottostima alle penetrazioni maggiori.
#ill("fit", 70%, [Identificazione della risposta normale dei provini S0 e S20 · 03b, p. 330 · Ciotti et al., 2019]) <fig-fit>
A p. 330 le ordinate sono forze in N e le ascisse affondamenti $d$ in mm. Per S0 sono riportati $1,3d$ e $0,089d^2+0,5d$, per S20 $0,91d$ e $0,053d^2+0,23d$. La curvatura rende la pendenza dipendente dal punto di lavoro. A p. 332 per la forma chiusa gli errori medi assoluti lineare/quadratico sono 1,7/1,3 e 2,3/1,3 mm. Per l’ibrido sono 1,2/0,4 e 1,5/0,5 mm. Il riquadro precisa 0,39 e 0,54 mm. Con avvio rigido il quadratico fallisce nel caso riportato, con avvio analitico convergono entrambi. Sono indicati meno di 1 ms per l’ibrido, ciclo ROS a 200 Hz e acquisizione a 50 Hz.
== Laboratorio del 26 ottobre
#fonte("03c_Calibration_and_Intrinsic_Tactile_Sensing.pdf · orig. 1-4 / loc. 1-4 · Appunti_Utili/03e_Calibrazione e 03f_ITS · guide, dati e codice")

*03e, asse verticale ATI Mini 45.* Il file `main.py` lascia da implementare caricamento, stima, grafici e verifiche. La soluzione `main_completo.py` usa i conteggi grezzi. Si applica @reg nella direzione conteggio → N, diversa dall’esempio tensione in funzione della forza.

+ Leggi `data/dataset_pesi.csv`. Per ciascuna delle 31 righe poni $x=$ `count` e $y=9,81 m$ con massa in kg. Ignora la colonna di conversione di fabbrica.
+ Costruisci le colonne uno e $x$, risolvi con `numpy.linalg.lstsq`, calcola $y-hat(y)$ e confronta salita e discesa alle masse comuni.
+ Blocca i parametri. Su `dataset_pesi_valid.csv` usa $e=hat(y)-y$, media, radice dell’errore quadratico medio (RMSE) e massimo assoluto.

Ricalcolo sui file forniti, con $a_0=-22,30236$ N, $a_1=-9,66031 dot 10^(-7)$ N/conteggio e $R^2=0,998843$. Il segno è coerente con conteggi più negativi all’aumentare della massa. Sui 31 campioni il residuo $r=y-hat(y)$ ha media 0,0000 N, deviazione standard campionaria 0,1542 N e massimo assoluto 0,2762 N. Con intercetta libera, la media nulla è già imposta dalle equazioni normali. Per il controllo dell’isteresi si accoppiano invece righe con la stessa massa nei due versi. Il massimo scarto assoluto è 0,4576 N a 0 kg. I conteggi iniziale e finale sono −22 800 685 e −23 274 339. Moltiplicando la differenza iniziale meno finale per la pendenza negativa si ottiene −0,4576 N. Questa prova da sola non separa una deriva temporale dall’effetto della storia del carico.

Sulla validazione si usa il segno opposto al residuo di taratura. Gli errori per palla da tennis, tazza, angolare e Johnson sono rispettivamente 0,03671, 0,06514, 0,09711 e −0,02079 N. Media 0,04454 N, RMSE 0,06216 N e massimo 0,09711 N. Questi quattro oggetti non caratterizzano da soli l’intero intervallo.

*03f, contatto su ATI Nano 17.* In `its/its_solver.py` l’ellissoide è fornito. `its/its_solver_completo.py` completa sfera, cilindro circolare e piano. Le unità sono N, mm e N mm.

+ Definisci la superficie con `set_surface` e porta le misure nello stesso riferimento. Scarta $norm(f)<10^(-3)$ N. Per la sfera poni $A=I$ nelle relazioni precedenti.
+ Per il cilindro attorno a $z$ poni $b=(f_x,f_y,0)^T$, $a=(0,0,m_z)^T$ e $L=R^2 norm(b)^2-m_z^2$. Rifiuta $L<=0$, altrimenti $K=-u/sqrt(L)$. Per $K!=0$ usa $c=(K^2 a+K b times m+u f)/(K norm(b)^2)$. Se $K=0$ interseca l’asse con la superficie.
+ Sul piano $z=h$ con normale $+z$ rifiuta $abs(f_z)<10^(-12)$ e calcola $c=((0,0,f_z)^T times m+h f_z f)/f_z^2$.
+ Rifiuta valori non finiti o $f^T n>=0$. Restituisci $c,n,-f^T n,f-(f^T n)n$ e $(m-c times f)^T n$.

#nota("Esito riproducibile")[Su una copia con la soluzione al posto dello scheletro, `tests/test_its.py` dà 13 prove superate e 4 fallite. Le quattro varianti di `test_fingertip_pose` passano `orientation` e `displacement`, assenti dal costruttore. L’errore precede il calcolo del contatto. Nessuna prova fisica è stata eseguita.]
Una misura interna conserva la risultante, ma perde la distribuzione locale. Per osservarne l’evoluzione conviene guardare direttamente la pelle del sensore.
#ripasso

*Perché la torsione non si ricava da $m$ da solo?* Il momento al polo contiene anche $c times f$. Solo il prodotto con $f$ elimina il braccio senza conoscere $c$.

*Come separare due intersezioni reali?* Si controlla il segno con la normale uscente. Nel modello unilaterale si conserva quella compressiva.

*Un centroide accurato implica pressione nota?* Distribuzioni diverse possono produrre la stessa forza e lo stesso momento. L’inversione recupera la loro rappresentazione equivalente.
