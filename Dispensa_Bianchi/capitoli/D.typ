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

== Soluzione analitica sull’ellissoide <sec-ellissoide>
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 280–291 / loc. 55–66. Confronto con la guida del laboratorio 03f.")

=== Perché proprio l’ellissoide

Nel paragrafo precedente abbiamo stabilito che, su un corpo convesso e regolare, il centroide compatibile con le misure è uno solo. Manca un procedimento per calcolarlo. Le quattro equazioni di @ridotto-its sono non lineari per una superficie generica. Esiste però una famiglia abbastanza ricca per approssimare molti polpastrelli, per la quale tutto si riduce a un'equazione di secondo grado. Scegliamo gli assi della terna $B$ coincidenti con gli assi principali e l'origine nel centro. La superficie è
$ S(bold(r))=bold(r)^T A^T A bold(r)-R^2=0, quad A="diag"(1/alpha,1/beta,1/gamma) , $
dove $R>0$ è un fattore di scala introdotto per comodità. Poiché $A$ è diagonale, $A^T A=A^2$. Ponendo due coordinate a zero si legge subito che i semiassi sono $R alpha$, $R beta$, $R gamma$. Le slide richiedono $0<1\/alpha,1\/beta,1\/gamma<=1$, cioè $A$ definita positiva con coefficienti al più unitari. Non è una restrizione geometrica, perché moltiplicando $A$ e $R$ per la stessa costante la superficie non cambia.

La p. 284 elenca tre casi particolari. La sfera ha $A=I$. Il cilindro attorno a $z$ si ottiene per $gamma->infinity$, cioè $1\/gamma->0$, con $alpha=beta=1$. Per il piano la slide mostra $A="diag"(1\/gamma,1\/gamma,1)$ con $gamma->infinity$. Restano allora $z^2=R^2$, due piani paralleli, dei quali si usa quello del sensore. In questi limiti $A$ diventa singolare e le formule che contengono $A^(-1)$ non sono più utilizzabili. Il codice del laboratorio tratta infatti cilindro e piano con funzioni separate.

=== Dal sistema non lineare a un sistema lineare in $bold(c)$

Calcoliamo il gradiente. Per una matrice $B$ qualsiasi vale $nabla (bold(r)^T B bold(r))=(B+B^T) bold(r)$. Con $B=A^2$ simmetrica,
$ nabla S(bold(c))=2 A^2 bold(c), quad bold(n)=(A^2 bold(c))/norm(A^2 bold(c)), quad bold(q)=K/2 nabla S=K A^2 bold(c) . $
Sostituiamo $bold(p)=bold(f)$ e quest'ultima espressione di $bold(q)$ nel bilancio dei momenti di @its. Il prodotto vettoriale è lineare in $bold(c)$. Scriviamo $S(bold(f))$ per la matrice antisimmetrica di @antisimmetrica, da non confondere con la funzione di superficie $S(bold(r))$, e usiamo $bold(c) times bold(f)=-bold(f) times bold(c)=-S(bold(f))bold(c)$. Otteniamo
$ Gamma(K) bold(c)=bold(m), quad Gamma(K)=K A^2-S(bold(f))=mat(K\/alpha^2,f_3,-f_2;-f_3,K\/beta^2,f_1;f_2,-f_1,K\/gamma^2), quad bold(c)^T A^2 bold(c)=R^2 . $ <ellisse>
Il guadagno concettuale è notevole. Per un valore fissato di $K$ la posizione si ricava risolvendo un sistema lineare. L'unica non linearità rimasta è lo scalare $K$, che verrà fissato dal vincolo di appartenenza alla superficie.

*Quando si può invertire?* Con $D=det A=1\/(alpha beta gamma)$, sviluppando il determinante i termini incrociati $f_1 f_2 f_3$ si elidono e restano
$ det Gamma(K)=K(K^2 D^2+norm(A bold(f))^2) . $ <det-gamma>
La parentesi è strettamente positiva se $bold(f)!=bold(0)$. L'unico valore singolare è quindi $K=0$, che per @invariante-its corrisponde a $bold(f)^T bold(m)=0$, cioè a torsione nulla. Sono due regimi distinti, da trattare separatamente.

=== Torsione non nulla: l’inversa esplicita

Con $u=bold(f)^T bold(m)!=0$ le slide scrivono direttamente il risultato. Lo ricaviamo, perché all'orale è il passaggio meno ovvio. Poniamo $P=K A^2$, diagonale e invertibile, così $Gamma=P-S(bold(f))$. Consideriamo la matrice
$ Lambda="adj"(P)+bold(f) bold(f)^T+S(P bold(f)), quad "adj"(P)=det(P) P^(-1)=K^2 D^2 A^(-2) . $
Moltiplichiamo $Gamma Lambda$ e raccogliamo i sei termini. Il primo è $P thin "adj"(P)=det(P) I$. Per il prodotto delle due matrici antisimmetriche vale $S(bold(a))S(bold(b))=bold(b) bold(a)^T-(bold(a)^T bold(b))I$, quindi $-S(bold(f))S(P bold(f))=(bold(f)^T P bold(f))I-P bold(f) bold(f)^T$. L'ultimo addendo cancella $P bold(f) bold(f)^T$. Il termine $S(bold(f)) bold(f) bold(f)^T$ è nullo. Restano $P S(P bold(f))-S(bold(f))"adj"(P)$, che si annullano per l'identità $P(P bold(f) times bold(x))=det(P)(bold(f) times P^(-1) bold(x))$ valida per $P$ simmetrica invertibile. Dunque
$ Gamma Lambda=(det P+bold(f)^T P bold(f)) I=det(Gamma) I, $
e l'inversa è $Lambda\/det Gamma$. Applicandola a $bold(m)$ si ottiene la formula di p. 287,
$ bold(c)(K)=(K^2 D^2 A^(-2) bold(m)+K (A^2 bold(f)) times bold(m)+u bold(f))/(K(K^2 D^2+norm(A bold(f))^2)) . $ <centro>

=== Dal vincolo di superficie alla biquadratica

Imponiamo ora $norm(A bold(c))^2=R^2$. A prima vista il numeratore genera un'equazione di grado sei. Moltiplichiamolo per $A$ e usiamo l'identità $A(bold(a) times bold(b))=det(A)(A^(-1)bold(a)) times (A^(-1)bold(b))$,
$ A bold(N)=K^2 D^2 A^(-1) bold(m)+K D (A bold(f)) times (A^(-1) bold(m))+u A bold(f) , $
dove $bold(N)$ è il numeratore di @centro. Il termine centrale è ortogonale agli altri due. Il quadrato della sua norma si calcola con l'identità di Lagrange, ricordando che $(A bold(f))^T (A^(-1) bold(m))=u$. Posto $M=norm(A^(-1)bold(m))^2$ e $F=norm(A bold(f))^2$, si ha
$ norm(A bold(N))^2 &=K^4 D^4 M+K^2 D^2(F M-u^2)+2 K^2 D^2 u^2+u^2 F \
 &=(K^2 D^2+F)(K^2 D^2 M+u^2) . $
La prima parentesi coincide con un fattore del denominatore al quadrato e si semplifica. Rimane $R^2 K^2(K^2 D^2+F)=K^2 D^2 M+u^2$, cioè
$ D^2 R^2 K^4-sigma K^2-u^2=0, quad sigma=D^2 norm(A^(-1) bold(m))^2-R^2 norm(A bold(f))^2 . $ <biquad>
È un'equazione di secondo grado in $K^2$.

*Quale delle quattro radici?* Il prodotto delle due radici in $K^2$ vale $-u^2\/(D^2 R^2)<0$. Una è negativa e produce $K$ immaginari. Resta una sola radice positiva, con due segni possibili per $K$. Il segno lo decide la fisica. Da $u=bold(f)^T bold(q)=K bold(f)^T A^2 bold(c)$ e dal vincolo di compressione $bold(f)^T A^2 bold(c)<0$ segue che $K$ ha segno opposto a $u$,
$ K=(-"sign"(u))/(sqrt(2) R D) sqrt(sigma+sqrt(sigma^2+4 D^2 R^2 u^2)) . $ <radice>
Sostituendo in @centro si ottiene $bold(c)$, poi $bold(n)$, la coppia $bold(q)=K A^2 bold(c)$ e la scomposizione di $bold(f)$ in parte normale e tangenziale. La soluzione è chiusa, deterministica e di costo costante, qualità decisive in un anello di controllo.

*Una cautela numerica.* Se $sigma<0$ e $abs(u)$ è piccolo, la somma $sigma+sqrt(dot)$ in @radice sottrae due numeri quasi uguali. Moltiplicando per il coniugato si ottiene la forma equivalente $K^2=2u^2\/(sqrt(sigma^2+4D^2R^2u^2)-sigma)$, che non soffre di cancellazione. Se invece $sigma>0$ e $u=0$, @biquad ammette $K^2=sigma\/(D^2 R^2)$, ma quella radice è spuria: $sigma>0$ significa che l'asse della forza non incontra la superficie.

=== Esempio numerico completo

#nota("Esempio costruito")[Ellissoide con semiassi $10,10,20$ mm, quindi $R=1$ e $A="diag"(0.1,0.1,0.05)$ mm⁻¹. La cella misura $bold(f)=(-1,2,-4)^T$ N e $bold(m)=(-30.8,8,12.8)^T$ N mm. Cerchiamo il contatto.]

Si calcolano le grandezze intermedie. $D=5 dot 10^(-4)$ mm⁻³. $norm(A bold(f))^2=0.01+0.04+0.04=0.09$. $norm(A^(-1) bold(m))^2=308^2+80^2+256^2=166800$. $u=30.8+16-51.2=-4.4$. Quindi
$ sigma=25 dot 10^(-8) dot 166800-0.09=-0.0483, quad sqrt(sigma^2+4 D^2 u^2)=0.0485, $
$ K^2=(-0.0483+0.0485)/(2 dot 25 dot 10^(-8))=400, quad K=+20, $
con segno positivo perché $u<0$. Sostituendo in @centro si trova $bold(c)=(6,0,16)^T$ mm. Controlli: $36\/100+256\/400=1$, il punto è sulla superficie. $A^2 bold(c)=(0.06,0,0.04)^T$ e $bold(f)^T A^2 bold(c)=-0.22<0$, il contatto è compressivo. $bold(q)=20 A^2 bold(c)=(1.2,0,0.8)^T$ N mm e $bold(c) times bold(f)=(-32,8,12)^T$, la cui somma restituisce $bold(m)$. La normale è $(0.832,0,0.555)^T$, la compressione $-bold(f)^T bold(n)=3.05$ N.

=== Torsione nulla: l’asse della forza

Se $u=0$ e il contatto è compressivo, @radice dà $K=0$ e $Gamma=-S(bold(f))$ ha rango due. La formula @centro diventa indeterminata, ma il problema è più semplice. Senza coppia locale vale $bold(m)=bold(c) times bold(f)$. Moltiplicando vettorialmente per $bold(f)$ si ha $bold(f) times bold(m)=norm(bold(f))^2 bold(c)-(bold(f)^T bold(c)) bold(f)$, da cui
$ bold(c)=bold(c)_0+t bold(f), quad bold(c)_0=(bold(f) times bold(m))/norm(bold(f))^2, quad norm(A bold(f))^2 t^2+2 (bold(c)_0^T A^2 bold(f)) t+norm(A bold(c)_0)^2-R^2=0 . $ <asse>
Il punto $bold(c)_0$ è il piede della perpendicolare dall'origine alla retta d'azione. Il parametro $t$ si trova intersecando la retta con l'ellissoide. Un discriminante negativo segnala misure incompatibili. Due radici distinte corrispondono all'ingresso e all'uscita della retta. Lungo il verso di $bold(f)$, che entra nel corpo, il contatto compressivo è la *prima* intersezione, cioè la radice minore. Un discriminante nullo è una tangenza e viola $bold(f)^T bold(n)<0$. La forza nulla non definisce alcuna retta e in pratica si impone una soglia: il codice del laboratorio usa 0,2 N nel programma principale.

== Soluzione iterativa per superfici generiche <sec-iterativa>
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 292–295 / loc. 67–70.")

=== Il residuo e il suo Jacobiano

Quando la punta non è un ellissoide si torna al sistema di @ridotto-its e lo si tratta come ricerca degli zeri di una funzione non lineare. Si raccolgono le incognite in $bold(x)=(c_1,c_2,c_3,K\/2)^T$ e si definisce il residuo $bold(g)(bold(x))$ con
$ g_1 &=x_4 partial S\/partial x_1-f_2 x_3+f_3 x_2-m_1, quad & g_2 &=x_4 partial S\/partial x_2-f_3 x_1+f_1 x_3-m_2, \
 g_3 &=x_4 partial S\/partial x_3-f_1 x_2+f_2 x_1-m_3, quad & g_4 &=S(x_1,x_2,x_3) . $
Si cerca $bold(g)(bold(x))=bold(0)$. Serve soltanto che $S$ sia abbastanza regolare, anche senza forma chiusa. La slide chiama questa scrittura forma per il metodo di rilassamento.

Le slide non riportano il Jacobiano. Derivando per blocchi, e usando $bold(c) times bold(f)=-S(bold(f))bold(c)$, si ottiene
$ J_g (bold(x))=mat(x_4 H_S (bold(c))-S(bold(f)),nabla S(bold(c));nabla S(bold(c))^T,0) , $ <jac-its>
dove $H_S$ è l'hessiana di $S$. Per l'ellissoide $H_S=2A^2$ e il blocco in alto a sinistra è $K A^2-S(bold(f))=Gamma(K)$. Il metodo iterativo e quello chiuso guardano la stessa matrice.

*Newton–Raphson e discesa del gradiente.* Linearizzando $bold(g)(bold(x)+bold(d)) approx bold(g)(bold(x))+J_g bold(d)$ si possono seguire due strade. Imporre l'annullamento del modello lineare dà il passo di Newton. Ridurre il costo $L=bold(g)^T bold(g)\/2$ dà un passo lungo l'antigradiente,
$ J_g bold(d)_"N"=-bold(g), quad nabla L=J_g^T bold(g), quad bold(d)_"G"=-eta J_g^T bold(g), quad eta>0 . $ <newton>
Il passo di Newton converge quadraticamente vicino a una radice con Jacobiano invertibile, ma richiede la soluzione di un sistema a ogni iterazione. La direzione del gradiente è sempre di discesa al primo ordine, poiché $nabla L^T bold(d)_"G"=-eta norm(J_g^T bold(g))^2<=0$, ma un passo $eta$ troppo grande fa crescere il costo e uno troppo piccolo rallenta. La p. 294 indica il secondo come scelta più robusta.

#nota("Controllo sul condizionamento")[La p. 294 afferma che il Newton–Raphson diretto è costoso o mal condizionato soprattutto con coppia locale piccola. Il blocco $x_4 H_S-S(bold(f))$ è in effetti singolare per $x_4=0$. La matrice completa @jac-its, però, ha determinante $-nabla S^T "adj"(x_4 H_S-S(bold(f))) nabla S$, che per $x_4=0$ vale $-(bold(f)^T nabla S)^2$ ed è non nullo per ogni contatto compressivo. La difficoltà riguarda quindi gli schemi che invertono il solo blocco, la diversa scala fra le equazioni e i contatti quasi radenti. Il numero di condizionamento dipende inoltre dalle unità scelte.]

*Prova numerica costruita.* Sui dati dell'esempio precedente, partendo dal polo $bold(c)=(0,0,20)^T$ mm con $x_4=0$, il passo di Newton con @jac-its produce

#table(columns:(.6fr,2.6fr,1.3fr,1.3fr),table.header([$k$],[$(c_1,c_2,c_3)$ in mm, $x_4$],[$norm(bold(g)_(1:3))$],[$abs(g_4)$]),
[0],[(0; 0; 20), 0],[32,1],[0],
[1],[(7; −2,3; 20), 11],[1,62],[0,54],
[2],[(6,166; −0,326; 16,647), 9,794],[0,056],[0,074],
[3],[(6,0057; −0,0103; 16,019), 9,968],[1,4 · 10⁻³],[2,2 · 10⁻³],
[4],[(6,0000; 0,0000; 16,000), 10,000],[8 · 10⁻⁶],[2 · 10⁻⁶])

La radice ha $x_4=K\/2=10$, coerente con $K=20$. Il numero di errori decimali si raddoppia circa a ogni passo, il comportamento quadratico atteso. Con un punto iniziale lontano o una superficie non convessa la successione potrebbe convergere a un'altra radice, anche trattiva: la p. 295 ricorda che l'unicità geometrica non garantisce la convergenza numerica. Si inizializza di solito con la stima del campione precedente, o con la soluzione chiusa di un ellissoide che approssima la punta, e si controllano a posteriori residui e segno di $bold(f)^T bold(n)$.

== Dispositivi e applicazioni <sec-applicazioni>
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 296–320 / loc. 71–95.")

=== Il Tactile Toolbox e la prova di localizzazione

Il Tactile Toolbox delle pp. 296–299 è un programma che legge celle della famiglia ATI, risolve il problema intrinseco, mostra in tempo reale superficie e contatto e stima i coefficienti di attrito statico lineare e torsionale. La @fig-toolbox mostra una schermata con un'interfaccia piana. Le barre riportano forza normale, forza tangenziale e coppia normale, la tabella il punto di contatto, la forza e il momento.

#ill("toolbox", 82%, [Schermata del Tactile Toolbox su un'interfaccia piana. Fonte 03b, p. 298.]) <fig-toolbox>

La schermata è un ottimo esercizio di verifica, perché contiene sia i dati sia il risultato. Per il piano $z=h=10$ mm con normale $+z$ la coppia locale è lungo $z$ e le prime due componenti del momento contengono solo il braccio: $m_x=c_y f_z-h f_y$ e $m_y=h f_x-c_x f_z$. Ne segue
$ c_x=(h f_x-m_y)/f_z, quad c_y=(h f_y+m_x)/f_z, quad xi=m_z-(c_x f_y-c_y f_x) . $ <piano-chiuso>
Con $bold(f)=(0.192757,1.06492,-3.85197)^T$ N e $bold(m)=(56.2905,-45.3981,-7.11126)^T$ N mm si trova $c_x=-12.286$ mm e $c_y=-17.378$ mm, cioè i valori mostrati nel riquadro. La coppia locale vale circa $2.62$ N mm, diversa anche nel segno da $m_z=-7.11$ N mm. La compressione è $3.85$ N e il rapporto tangenziale su normale circa $0.28$, quindi per non scorrere serve $mu>=0.28$.

La valutazione delle pp. 300 usa un'interfaccia di $46 times 46$ mm con otto punti di riferimento a passo 13 mm. Nella @fig-loc-num i punti neri sono le posizioni nominali, le nuvole le ricostruzioni e i punti rossi le loro medie. Gli assi sono $x$ e $y$ in mm.

#ill("loc-num", 78%, [Punti nominali e ricostruiti, con distanza media e deviazione standard. Fonte 03b, p. 300.]) <fig-loc-num>

Le distanze medie vanno da 0,72 a 1,17 mm, con media degli otto valori 0,89 mm, mentre le deviazioni standard stanno fra 0,01 e 0,21 mm. L'errore medio è molto più grande della dispersione. Si tratta quindi soprattutto di uno scarto sistematico, compatibile con errori di allineamento fra terna del sensore e pezzo, di geometria o di taratura. Una media di molte letture ridurrebbe il rumore ma non questo contributo. La slide non isola le cause.

=== Il manipolando strumentato

Il manipolando delle pp. 301–302 (Altobelli, Bianchi e altri, ICORR 2015) serve a studiare la presa umana a più dita. Usa 3+1 celle a sei assi, sensori di posizione e provini intercambiabili. Le superfici possono essere rigide, cedevoli non deformabili, cioè montate su un elemento elastico ma con forma invariata, oppure cedevoli e deformabili. Si possono così variare gli indizi cutanei a parità di compito. La distinzione fra le ultime due ha conseguenze sul calcolo: con forma invariata l'algoritmo resta valido nel riferimento della faccia, con deformazione serve quanto vedremo nel § 4.7.

Poiché l'oggetto si muove, ogni cella misura anche il peso di ciò che porta a valle, con un effetto che dipende dall'orientamento. Con massa $m_o$, baricentro $bold(rho)$ nella terna del sensore e rotazione $R$ dal sensore alla terna inerziale, in condizioni quasi statiche si ha
$ bold(f)_"mis"=bold(b)_f+m_o R^T bold(g), quad bold(m)_"mis"=bold(b)_m+bold(rho) times (m_o R^T bold(g)) . $ <gravita-its>
È una ricostruzione: la slide dice che si compensano gli offset e si stimano i parametri inerziali per diverse pose, senza scrivere il modello. Le incognite $bold(b)_f,bold(b)_m,m_o,bold(rho)$ compaiono linearmente se si usa $m_o bold(rho)$ come parametro, quindi bastano letture a vuoto in più orientamenti e i minimi quadrati del § 3.3. Il residuo di questa compensazione finisce direttamente in $bold(f)$ e $bold(m)$, e per @errore-braccio pesa di più ai piccoli carichi.

=== ThimbleSense: l’ITS indossabile

Come misurare forze e punti di contatto sulle dita di una persona senza coprire il polpastrello con un sensore? Il principio di @fig-braccio-its si applica con un guscio esterno che riceve il contatto e un supporto interno solidale al dito, collegati *solo* attraverso la cella. La @fig-thimble mostra il progetto finale di ThimbleSense (Battaglia e altri, IEEE Transactions on Haptics, 2016).

#ill("thimble", 88%, [Supporto interno (rosso), cella (blu) e supporto esterno (verde). Fonte 03b, p. 306.]) <fig-thimble>

L'intercapedine fra i due supporti è essenziale. Se il guscio esterno toccasse quello interno, una parte del carico passerebbe dal contatto meccanico senza attraversare il trasduttore e il bilancio di @its sarebbe falsato. La @tab-thimble riporta i dati della p. 307.

#figure(table(columns:(1.5fr,1fr),table.header([Grandezza],[Valore]),
[Cella],[ATI Nano 17 (9,1 g)],[Forza massima],[35 N],[Coppie massime $T_x,T_y,T_z$],[250 N mm],
[Massa complessiva],[22 g],[Materiale indicato in tabella],[Al 7076],[Ingombro],[42 × 22 × 21 mm],
[Spessore guscio esterno / interno],[1 / 0,5 mm],[Intercapedine],[1 mm]),
caption:[Dati di ThimbleSense. Fonte 03b, p. 307.]) <tab-thimble>

La p. 308 mostra un'analisi agli elementi finiti con 35 N e 35,355 N applicati. La deformazione totale massima è circa $0.974$ mm, di poco inferiore all'intercapedine di 1 mm. Se quei casi rappresentano le condizioni più severe, al carico massimo i due gusci restano separati, ma con un margine di poche decine di micrometri. È il compromesso di progetto: un guscio più rigido o un gioco più ampio allontanano il rischio di contatto parassita, ma aumentano massa e ingombro su un dito. La lettura del margine è una deduzione dalle figure, la slide non la commenta.

La cella non sa dove si trovi il dito nello spazio. Nelle pp. 309–310 un supporto con LED e una corona di telecamere di un sistema di cattura del moto ricostruiscono la posa di ciascun ditale. Combinando posa e centroide si esprimono punti e forze in una terna comune, cioè proprio ciò che serve per costruire la matrice di presa di @presa su prese reali di una palla, un uovo o una bottiglia.

=== Mani robotiche e riflesso di presa

Le pp. 311–317 montano ThimbleSense sulla DLR Hand II e sulla Pisa/IIT SoftHand. Il problema discusso è lo scorrimento. Stringere più forte è la risposta più semplice, ma danneggia gli oggetti fragili. L'alternativa è un comportamento riflesso simile a quello umano, che aumenta la chiusura solo quando e quanto serve (Ajoudani e altri, ICRA 2016). Occorre perciò misurare la forza sulle falangi distali. Nel linguaggio del § 4.1, la distanza dal bordo del cono si legge da @cono-hf come $mu f_z-norm(bold(f)_t)$: quando si riduce verso zero si aumenta la forza normale prima che il dito scorra. La mano sottoattuata ha un solo motore, quindi il riflesso modifica un comando globale di chiusura e non le singole forze di contatto.

=== Exosense

Il sistema ottico di tracciamento vincola ThimbleSense al laboratorio. Exosense (Battaglia e altri, ICRA 2018) lo sostituisce con un esoscheletro passivo della mano: catene cinematiche con encoder magnetici su ogni dito, una base sul dorso, una IMU e una dima di calibrazione (pp. 318–320). La posa dei polpastrelli si ottiene per cinematica diretta dagli angoli misurati. Si guadagna portabilità. Si pagano la massa aggiunta, la calibrazione della catena e la propagazione degli errori angolari lungo i segmenti, che per piccoli errori $delta theta_j$ produce uno spostamento dell'ordine di $sum_j ell_j delta theta_j$.

== Come cambia la stima su una superficie morbida? <sec-morbida>
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 321–333 / loc. 96–108. Ciotti et al., ICRA 2019, citato alle pp. 323 e 330.")

=== Che cosa smette di valere

Tutto il procedimento usa la superficie nota $S$. Su un materiale morbido la superficie reale sotto carico è $S_d$, in generale sconosciuta. La @fig-deform-its riassume il problema delle pp. 321–322.

#ill("deform-its", 56%, [Profilo nominale $S(r)$ e profilo deformato $S_d (r)$. Fonte 03b, p. 322.]) <fig-deform-its>

Il metodo convenzionale continua a restituire il centroide riferito a $S$, ancora utile se la zona di contatto soddisfa le condizioni di localizzazione del § 4.2. All'aumentare della penetrazione, però, $S$ rappresenta sempre peggio la configurazione fisica, l'attrito restringe le condizioni in cui la soluzione è affidabile e $S_d$ può diventare localmente non convessa, perdendo la garanzia di unicità. L'errore non è casuale: cresce con la forza.

=== Il modello a ellissoide contratto

L'idea di Ciotti e coautori è usare la *forza* misurata per stimare di quanto la superficie si è ritirata. Con deformazione $Delta bold(d)=(Delta d_x,Delta d_y,Delta d_z)^T$ e una legge $bold(f)=bold(h)(Delta bold(d))$ identificata sperimentalmente, si sostituisce all'ellissoide di semiassi $a,b,c$ quello di semiassi ridotti,
$ S'(bold(c);Delta bold(d))=c_x^2/(a-Delta d_x)^2+c_y^2/(b-Delta d_y)^2+c_z^2/(c-Delta d_z)^2-1=0, $
$ A'="diag"(1/(a-Delta d_x),1/(b-Delta d_y),1/(c-Delta d_z)), quad (bold(f)-bold(h)(Delta bold(d)))^T bold(n)=0 . $ <morbida>
Le formule richiedono semiassi ridotti positivi. L'ultima equazione impone che la componente normale della forza misurata coincida con quella prevista dalla legge di deformazione. Nelle slide la lettera $c$ indica sia il terzo semiasse sia il centroide $bold(c)$: il grassetto li distingue.

Sono proposte tre strategie (p. 331).

+ *Forma chiusa.* Si inverte $bold(h)$ per ottenere $Delta bold(d)$, si costruisce $A'$ e si applicano @radice e @centro con $R=1$. È rapida e deterministica, ma la geometria deformata è approssimata.
+ *Iterativa.* Lo stato è $bold(x)=(bold(c)^T,K,Delta bold(d)^T)^T$ e il residuo $bold(g)_"soft"$ raccoglie le tre equazioni di momento, con $K partial S'\/partial bold(c)$ al posto di $x_4 nabla S$, la superficie $S'$ e la compatibilità normale. Si usa Levenberg–Marquardt, inizializzato con il centroide sulla superficie rigida.
+ *Ibrida.* Lo stesso solutore è inizializzato con il risultato della forma chiusa.

*Il passo di Levenberg–Marquardt.* Le slide citano l'algoritmo senza scriverlo. Nella forma standard, richiamata qui come complemento, il passo risolve
$ (J_g^T J_g+lambda I) bold(d)=-J_g^T bold(g) , $ <lm>
con $lambda>0$ adattato in base alla riduzione del costo. Per $lambda$ piccolo si ritrova il passo di Gauss–Newton, per $lambda$ grande un passo breve lungo l'antigradiente di @newton. La matrice è definita positiva anche quando $J_g$ non ha rango pieno o non è quadrata.

#nota("Chiusura del modello: questione aperta")[Il vettore $bold(x)$ delle pp. 327–329 ha sette componenti, tre di $bold(c)$, una per $K$ e tre di $Delta bold(d)$, mentre il residuo ha cinque righe. Cinque equazioni non determinano sette incognite. La chiusura richiede un'ipotesi ulteriore che le slide non esplicitano. Una lettura plausibile, suggerita dal fatto che a p. 330 si identifica la sola relazione fra forza e penetrazione $Delta d_z$, è che la deformazione sia descritta da un solo scalare, oppure da tre componenti legate da una direzione nota: le incognite diventerebbero cinque. È un'interpretazione, non un'affermazione della fonte. Il termine @lm rende comunque calcolabile un passo anche per un sistema sottodeterminato, ma in quel caso la soluzione dipende dal punto iniziale. Il lavoro originale non è presente nel repository e la questione va verificata su di esso.]

=== Identificazione di $h$ e risultati

Due provini ellissoidali di silicone, indicati S0 e S20, sono compressi con una macchina di prova Zwick/Roell ProLine Z005 in configurazione perpendicolare e con due inclinazioni della base. Nella @fig-fit le ascisse sono affondamenti in mm, le ordinate forze in N, i punti neri i dati, la retta blu il modello lineare e la curva rossa il quadratico.

#ill("fit", 70%, [Caratteristiche forza–penetrazione dei provini S0 e S20. Fonte 03b, p. 330, Ciotti e altri, 2019.]) <fig-fit>

Per S0 le leggi riportate sono $f=1.3 thin Delta d_z$ e $f=0.089 thin Delta d_z^2+0.5 thin Delta d_z$. Per S20 sono $f=0.91 thin Delta d_z$ e $f=0.053 thin Delta d_z^2+0.23 thin Delta d_z$. La retta sovrastima la forza nel primo tratto e la sottostima alle penetrazioni maggiori: la rigidezza locale $d f\/d Delta d_z$ cresce con il carico. Per la forma chiusa serve l'inversa, con la radice positiva nel caso $f=a delta^2+b delta$,
$ delta=(-b+sqrt(b^2+4 a f))/(2 a) . $ <inverti-h>
*Esempio costruito sulle leggi di S0.* A 2 N la retta prevede 1,54 mm di penetrazione e la parabola 2,70 mm. A 10 N si ottengono 7,69 e 8,16 mm. La scelta del modello sposta la superficie di oltre un millimetro proprio ai piccoli carichi.

La @fig-soft-err riporta l'errore medio assoluto di localizzazione in mm.

#ill("soft-err", 88%, [Errore medio per strategia, provino e legge di deformazione (blu lineare, arancio quadratica). Fonte 03b, p. 332.]) <fig-soft-err>

Per la forma chiusa gli errori con legge lineare e quadratica sono 1,7 e 1,3 mm su S0, 2,3 e 1,3 mm su S20. Per l'ibrido 1,2 e 0,4 mm su S0, 1,5 e 0,5 mm su S20. I valori migliori indicati sono 0,39 e 0,54 mm. Con inizializzazione dal centroide rigido la strategia iterativa converge con $h$ lineare e fallisce con $h$ quadratica; con inizializzazione dalla forma chiusa converge in entrambi i casi. La p. 333 riporta inoltre tempi di convergenza dell'ibrido inferiori a 1 ms, un ciclo ROS a 200 Hz e acquisizione a 50 Hz. Il messaggio della slide è un compromesso: il modello più fedele migliora l'accuratezza ma rende la convergenza più sensibile al punto di partenza. I risultati valgono per provini, inclinazioni e carichi di quello studio. Una legge quasi statica non descrive rilassamento e isteresi, che ritroveremo nel @cap-F.

== Laboratorio del 26 ottobre <sec-lab-26>
#fonte("03c_Calibration_and_Intrinsic_Tactile_Sensing.pdf · loc. 1–4 · 03d_Avvio_laboratori.pdf · Appunti_Utili/03e_Calibrazione e 03f_ITS, guide, dati e codice.")

L'esercitazione ha due parti: tarare un canale di una cella reale e implementare il calcolo del contatto. Serve Python 3.10 o successivo.

=== Parte 1: taratura dell’asse $F_z$ di una cella ATI Mini 45

*Obiettivo e dati.* Stimare la relazione fra conteggi grezzi e forza. Il file `data/dataset_pesi.csv` contiene 31 campioni con massa nota, in salita e discesa. Il file `main.py` lascia da implementare caricamento, stima, grafici e verifiche; `main_completo.py` è la soluzione.

*Modello e algoritmo.* Si assume $y=a_0+a_1 x$ con $x$ il conteggio e $y=9.81 thin m$ in N. Qui la taratura è scritta nel verso conteggio → forza, utile in esercizio perché fornisce direttamente la forza da una lettura.

+ Si costruisce la matrice con una colonna di uno e una colonna $x$.
+ Si risolve con `numpy.linalg.lstsq`, che usa la SVD e non forma $C^T C$. È importante, perché i conteggi sono dell'ordine di $10^7$ e accanto a una colonna di uno il condizionamento è pessimo, con quadrato nelle equazioni normali (§ 3.3).
+ Si calcolano residui e $R^2$, si confrontano salita e discesa alle masse comuni.
+ Si bloccano i parametri e si valutano gli errori $e=hat(y)-y$ sugli oggetti di `dataset_pesi_valid.csv`: media, radice dell'errore quadratico medio (RMSE) e massimo assoluto.

*Risultati riprodotti sui file forniti.* $a_0=-22.30236$ N, $a_1=-9.66031 dot 10^(-7)$ N per conteggio, $R^2=0.998843$. La pendenza negativa è coerente con conteggi più negativi all'aumentare della massa. I residui hanno media nulla, imposta dalle equazioni normali con intercetta libera, deviazione standard campionaria 0,1542 N e massimo assoluto 0,2762 N. A massa nulla il conteggio iniziale è −22 800 685 e quello finale −23 274 339: la differenza corrisponde a 0,4576 N. È il massimo scarto fra salita e discesa e da solo non permette di separare una deriva temporale (termica, di zero) dall'effetto della storia di carico.

Sulla validazione gli errori per palla da tennis, tazza, angolare e Johnson sono 0,037, 0,065, 0,097 e −0,021 N, con media 0,045 N e RMSE 0,062 N. Sono inferiori alla dispersione della taratura, ma quattro oggetti non caratterizzano l'intero intervallo.

=== Parte 2: contatto su ATI Nano 17

*Obiettivo.* Stimare in tempo reale punto di contatto, forze normale e tangenziale e coppia torsionale su un polpastrello di forma nota. In `its/its_solver.py` il caso dell'ellissoide è fornito; vanno scritti sfera, cilindro circolare e piano. Unità N, mm, N mm.

*Ingressi e uscite.* La classe `ITSSolver` riceve la superficie con `set_surface` e una lettura $(bold(f),bold(m))$ con `solve_contact_sensing_problem`. Restituisce un `ContactResult` con punto, normale, compressione $-bold(f)^T bold(n)$, forza tangenziale $bold(f)-(bold(f)^T bold(n))bold(n)$ e torsione $(bold(m)-bold(c) times bold(f))^T bold(n)$, oppure un risultato non valido con la causa. La funzione comune `_build_result` rifiuta valori non finiti e contatti non compressivi.

*Caso sfera.* Con $A=I$ e $R$ il raggio, @radice e @centro diventano
$ sigma=norm(bold(m))^2-R^2 norm(bold(f))^2, quad bold(c)=(K^2 bold(m)+K bold(f) times bold(m)+u bold(f))/(K(K^2+norm(bold(f))^2)) . $
*Caso cilindro*, asse $z$, raggio $R$. La formula si ricava direttamente. La normale è $(c_x,c_y,0)^T\/R$ e quindi la coppia locale non ha componente $z$: $m_z=(bold(c) times bold(f))_z$. Posto $bold(b)=(f_x,f_y,0)^T$ e $bold(c)_perp=(c_x,c_y,0)^T$, si ha $u=K bold(b)^T bold(c)_perp$ e $m_z=(bold(c)_perp times bold(b))_z$. L'identità di Lagrange dà $(u\/K)^2+m_z^2=R^2 norm(bold(b))^2$, da cui
$ K=(-u)/sqrt(R^2 norm(bold(b))^2-m_z^2), quad bold(c)=(K^2 (0,0,m_z)^T+K bold(b) times bold(m)+u bold(f))/(K norm(bold(b))^2) . $ <cilindro-chiuso>
Un radicando non positivo indica misure incompatibili. Il denominatore si annulla per una forza parallela all'asse, che su un cilindro illimitato non può essere compressiva.

*Caso piano*: si usano le relazioni @piano-chiuso nella forma $bold(c)=((0,0,f_z)^T times bold(m)+h f_z bold(f))\/f_z^2$, rifiutando $abs(f_z)$ quasi nullo.

*Procedimento sul sensore.* Si azzera la cella senza contatto (il programma media 100 campioni), si scartano le letture sotto soglia, si sceglie la superficie che corrisponde al puntale montato e si premono punti noti, controllando che il marcatore rosso segua il dito. Il collegamento usa il protocollo RDT su UDP della Net F/T; va impostata l'unità di coppia configurata nel dispositivo, perché un errore fra N m e N mm sposta il contatto di un fattore mille.

*Prove eseguite in questa revisione.* Su una copia isolata del codice, sostituendo lo scheletro con la soluzione, `pytest` esegue 21 prove: 17 superate e 4 fallite, di cui 13 superate e 4 fallite in `tests/test_its.py`. I quattro fallimenti riguardano `test_fingertip_pose`, che passa al costruttore i parametri `orientation` e `displacement` inesistenti: l'errore precede il calcolo del contatto. Separatamente, la formula @centro è stata controllata su 9661 contatti sintetici su ellissoidi casuali, con errore massimo di ricostruzione $2.3 dot 10^(-6)$ mm. Nessuna prova fisica è stata eseguita: richiede la cella.

*Analisi degli errori.* Offset non azzerato e peso del puntale entrano in $bold(f)$ e $bold(m)$; la geometria dichiarata e la posizione dell'origine della superficie rispetto alla terna del sensore entrano direttamente in $bold(c)$; ai piccoli carichi il rapporto segnale-rumore degrada secondo @errore-braccio. Un doppio contatto viene interpretato come un unico centroide, per @centroide-piano anche in un punto non toccato.

== Preparazione all'esame orale

=== Che cosa saper esporre, ricostruire e disegnare

Concetti: i tre modelli di contatto, matrice di presa e forze interne, dualità $J$/$J^T$, centroide di contatto, ipotesi di compressione, convessità e unicità. Formule da ricostruire: @presa, @cono-hf, @coppie-presa, @its, @ellisse, @det-gamma, @biquad, @radice, @asse. Dimostrazioni: centroide nell'inviluppo convesso, unicità su corpo convesso, riduzione alla biquadratica. Figure da disegnare: cono di attrito, mensola con carico in posizione ignota, ellissoide con $bold(f),bold(p),bold(q),bold(c)$, retta che attraversa un corpo non convesso, architettura di un ditale con intercapedine.

=== Errori concettuali frequenti

- Confondere il momento misurato $bold(m)$ con la coppia locale $bold(q)$: differiscono per $bold(c) times bold(f)$.
- Credere che $G bold(t)=-bold(w)$ determini le forze: restano le forze interne.
- Dire che il centroide è il baricentro geometrico dell'impronta: è pesato dalle pressioni.
- Dire che due soluzioni reali dell'intersezione sono entrambe ammissibili: una richiede trazione.
- Dire che l'unicità geometrica garantisce la convergenza del metodo iterativo.

=== Domande con risposta modello

*Che cosa distingue la misura tattile intrinseca da quella estrinseca?* L'intrinseca pone il trasduttore dietro la superficie, lungo il percorso del carico, e ricava il contatto dalle sei componenti del torsore e dalla geometria nota. Ottiene risultante, centroide e coppia locale con pochi canali, banda elevata e cablaggio semplice, ma non la distribuzione delle pressioni né due contatti separati. L'estrinseca distribuisce gli elementi sensibili sulla superficie o osserva la sua deformazione. *Domanda successiva: che cosa accade con due contatti?* Il sistema restituisce un unico torsore equivalente, e il punto calcolato può non coincidere con nessuno dei due.

*Come si risolve il problema sull'ellissoide?* Scrivo superficie, bilancio di forza, bilancio di momento e parallelismo fra coppia locale e normale. Il gradiente è lineare in $bold(c)$, quindi il momento diventa $Gamma(K)bold(c)=bold(m)$. Il determinante è $K(K^2D^2+norm(A bold(f))^2)$. Se $bold(f)^T bold(m)!=0$ inverto, sostituisco nel vincolo e ottengo una biquadratica; scelgo l'unica radice reale con segno che rende compressivo il contatto. Se $bold(f)^T bold(m)=0$ interseco l'asse della forza. *Perché il prodotto $bold(f)^T bold(m)$ è così importante?* È invariante al cambio di polo e rivela la coppia locale senza conoscere la posizione.

*Perché serve la convessità?* Per convessità la corda fra due candidati sta da un lato dei piani tangenti, il che, con la compressione, porta a una contraddizione. Se il corpo ha una rientranza esiste una retta che entra due volte, e una stessa forza lungo quella retta dà due letture identiche. *Sotto quali ipotesi?* Superficie regolare, contatto non adesivo, modello SF.

*Quando useresti il metodo iterativo?* Per superfici senza forma chiusa o per modelli che aggiungono incognite, come la deformazione. Costa di più, richiede un'inizializzazione e un controllo della convergenza, e va verificato a posteriori. *Come lo implementeresti su un robot?* Azzeramento e compensazione di gravità, soglia sulla forza, soluzione chiusa come inizializzazione, poche iterazioni di @lm partendo dalla stima precedente, scarto dei risultati con residuo alto o $bold(f)^T bold(n)>=0$.

*Domanda trasversale: che cosa unisce questo capitolo ai precedenti e ai successivi?* La taratura del § 3.3 produce il torsore che qui si inverte; il condizionamento della cella si propaga sul punto di contatto. Il cono di attrito e la matrice di presa tornano nel controllo della presa. La geometria deformabile, qui stimata con una legge forza–penetrazione, nel @cap-F sarà osservata con un sensore ottico.

#ripasso

*La torsione si ricava da $bold(m)$ da solo?* No, contiene anche il momento del braccio.

*Una localizzazione accurata implica pressione nota?* No, distribuzioni diverse possono avere la stessa risultante e lo stesso momento.
