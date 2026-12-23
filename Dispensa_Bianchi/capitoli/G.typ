#import "../stile.typ": *
#pagebreak(weak: true)
= Teleoperazione bilaterale e stabilità <cap-G>

== Chi chiude l’anello?
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 1-14 / loc. 1-14")

Una pinza remota incontra una superficie rigida. Come far sentire il contatto all’operatore senza innescare un secondo urto? La misura di forza ora è parte di una retroazione. Seguiamo la figura dall’operatore all’ambiente e poi in senso inverso.
#ill("anello", 87%, [Postazione locale e terminale remoto · 08, p. 6 · Springer Handbook of Robotics, 2016, come citato nella slide]) <fig-anello>
Il dispositivo locale (_master_) acquisisce il gesto. Il canale lo comunica al robot remoto (_slave_), che agisce sull’ambiente. Tornano immagini, suoni e, nella teleoperazione bilaterale, informazioni meccaniche restituite dal dispositivo aptico. L’operatore reagisce e modifica il comando. Una barriera può essere distanza, pericolo o diversa scala. Lo stesso dispositivo può interagire con una simulazione.

Un’interfaccia cinestetica a impedenza misura il moto e rende forza, con attuazione retroazionabile, basso attrito e piccola inerzia. Nella catena seriale un solo percorso collega le estremità. I meccanismi paralleli hanno catene chiuse. La p. 11 scrive $Z_x=F(s)/X(s)$ per posizione in ingresso. Nelle reti successive si usa invece $Z_v=F(s)/V(s)$. Con condizioni iniziali nulle $V=s X$ e $Z_x=s Z_v$. Nel caso traslazionale le unità sono rispettivamente N/m e N s/m.

La telepresenza (_telepresence_) è l’esperienza di essere sul posto. L’ideale meccanico è un utensile senza massa e infinitamente rigido. La trasparenza (_transparency_) si valuta confrontando le relazioni forza–moto. La stabilità riguarda l’evoluzione dell’intero anello.
== Come distribuire il controllo?
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 15-27 / loc. 15-27")

Nel controllo diretto l’utente comanda il moto, con ritorno unilaterale informativo oppure con retroazione di forza. Nel controllo condiviso (_shared control_) il robot modifica o completa il comando, ad esempio compensando tremore o stabilizzando il campo operatorio. Un vincolo virtuale (_virtual fixture_) funziona come un righello programmabile che guida lungo una direzione o esclude una regione.

Con supervisione (_supervisory control_) si assegnano compiti al sistema remoto che dispone di autonomia locale. Nella teleoperazione mediata da modello (_Model-Mediated Teleoperation_) l’operatore interagisce con una rappresentazione locale aggiornata dalle misure remote. Nella programmazione mediante telesensori il simulatore predittivo non replica il ritardo di comunicazione. Può mostrare variabili interne inaccessibili, ma richiede coerenza tra mondo reale, base di conoscenza e simulazione. La distinzione fra anello predittivo e anello reale spiega il raccordo ai gemelli digitali di p. 26.
== Perché un contatto rigido può far rimbalzare il robot?
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 28-49 / loc. 28-49")

Si linearizza una fase di contatto persistente. Indichiamo con $G_1$ il trasferimento del moto, con $G_2$ il ritorno di forza e con $Z_h,Z_e$ le relazioni forza–posizione di operatore e ambiente nello schema di p. 42. A un grado di libertà,
$ X_e=G_1 X_h, quad F_e=Z_e X_e, quad F_h=G_2 F_e, quad X_h=X_"ref"-Z_h^(-1) F_h . $ <loop>
Sostituendo a ritroso si trova $X_e=G_1 X_"ref"-G_1 Z_h^(-1)G_2 Z_e X_e$. Portando a sinistra il termine di ritorno,
$ G_L=G_1 G_2 Z_e/Z_h, quad X_e/X_"ref"=G_1/(1+G_L). $ <gl>
Un ambiente più rigido aumenta il modulo del guadagno a parità degli altri fattori. Un moto piccolo genera una forza grande. Se questa arriva dopo che l’operatore ha già reagito, il nuovo comando può provocare distacco e nuovo urto (_contact bounce_). Non si descrive l’intera commutazione contatto–distacco con un unico modello lineare.

Per l’anello aperto stabile assunto a p. 44, con poli strettamente nel semipiano sinistro, il diagramma completo di Nyquist non deve passare per −1 né circondarlo con avvolgimento netto non nullo. Con coefficienti reali il ramo negativo è il coniugato di quello positivo. Il punto critico è lo zero di $1+G_L$. Per anelli aperti instabili la regola semplificata non è applicabile.

Nella figura si leggono parte reale e immaginaria di $G_L(j omega)$, punto −1 e circonferenza unitaria. A sinistra si guarda l’intersezione con il semiasse negativo, a destra il modulo unitario.
#ill("nyquist", 90%, [Margine di guadagno e margine di fase · 08, p. 45]) <fig-nyquist>
Con $arg G_L(j omega_pi)=-pi$ e $abs(G_L(j omega_c))=1$, per gli attraversamenti considerati,
$ "GM"=1/abs(G_L(j omega_pi)), quad "PM"=pi+arg G_L(j omega_c), quad e^(-j omega T)=cos(omega T)-j sin(omega T). $ <margini>
Il ritardo puro $T$ in secondi lascia il modulo invariato e sottrae $omega T$ radianti. A un solo attraversamento il margine si annulla quando $omega_c T="PM"$ in radianti. I ritardi di andata e ritorno si sommano se i rispettivi fattori sono in cascata.

#nota("Derivazione ricostruita")[Per $G(s)=10 K/(s^3+6s^2+11s+6)$ della p. 46, ponendo $s=j omega$ si annulla la parte immaginaria a $omega=sqrt(11)$ rad/s. Il denominatore vale $6-66=-60$, dunque $G=-K/6$. Con $K=1$ il margine è 6, cioè circa 15,56 dB. A $omega=1$ il denominatore vale $10j$, perciò il margine di fase è 90°.]
La p. 49 indica influenza percettiva limitata sotto circa 30 ms per contatto continuo elastico e obiettivi sperimentali di andata e ritorno inferiori a 20–50 ms. Non sono soglie universali di stabilità.
== Passività come bilancio di energia
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 50-55 / loc. 50-55   •   08a_Positive_Realness_Notes.pdf · orig. 1 / loc. 1")

Le variabili astratte di ingresso e uscita possono avere un prodotto privo di significato meccanico. A una porta meccanica si considerano forza e velocità nello stesso punto e lungo assi coerenti. Il prodotto delle variabili coniugate dà potenza entrante in W. Con energia immagazzinata $E>=0$ in J e dissipazione $P_"diss">=0$, il bilancio è $P=dot(E)+P_"diss"$. Integrando per ogni ingresso ammissibile e ogni orizzonte $T>=0$,
$ W(T)=integral_0^T u^T(t)y(t) dif t >= E(T)-E(0) >= -E(0). $ <passiva>
Una molla ideale di rigidezza $k$ assorbe $P=k x dot(x)$ e conserva $E=k x^2/2$. Se all’inizio immagazzina 10 J può restituire 10 J senza altra alimentazione. Una potenza istantanea negativa durante lo scarico è ammissibile.

La connessione che scambia internamente potenze uguali e opposte conserva la disuguaglianza sommando i due bilanci. Nelle ipotesi delle slide la passività delle parti è una condizione sufficiente e conservativa per la stabilità dell’interazione. Il solo bilancio non implica decadimento asintotico di ogni stato. Nella discussione sull’interfaccia a impedenza la presa dell’utente introduce inerzia e smorzamento. Si considera anche il caso in cui nessuno impugni il dispositivo e il terminale remoto veda solo ambienti passivi.
== Accoppiare spazi di lavoro diversi
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 56-65 / loc. 56-65")

Con cinematica simile si accoppiano giunti corrispondenti. L’offset si calcola al momento dell’aggancio, con indici $m,s$ per locale e remoto e $d$ per il riferimento desiderato.
$ q_(s d)=q_m+q_0, quad q_(m d)=q_s-q_0, quad q_0=q_s-q_m . $ <giunti>
Per cinematiche diverse si accoppiano gli utensili. Fissata la scala di movimento $mu>0$ e la rotazione relativa $R_0=R_m^T R_s$ all’aggancio,
$ x_(s d)=mu x_m+x_0, quad x_(m d)=(x_s-x_0)/mu, quad R_(s d)=R_m R_0, quad R_(m d)=R_s R_0^T . $ <scala>
L’orientamento non si moltiplica per la scala lineare. Con il disaccoppiamento temporaneo (_clutching_) l’operatore può ricentrare il master mantenendo il riferimento remoto. Al nuovo aggancio porre $x_0=x_s-mu x_m$ evita un salto di posizione.

#nota("Derivazione ricostruita")[Se il modulo della forza resa è $lambda$ volte quella remota e $F_e=k_e x_s$, per incrementi a offset costante la rigidezza percepita vale $lambda mu k_e$. Per conservarla occorre $lambda mu=1$. Questo calcolo riguarda la rigidezza apparente. La conservazione della potenza impone invece il confronto separato dei prodotti forza–velocità.]
== Posizione–posizione e posizione–forza
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 66-72 / loc. 66-72")

Nel primo schema entrambi i dispositivi inseguono il riferimento dell’altro. Con errori $e_m=x_m-x_(m d)$, $e_s=x_s-x_(s d)$, rigidezze in N/m e smorzamenti in N s/m, i controllori proporzionali-derivativi (PD) applicano
$ F_m=-K_m e_m-B_m dot(e)_m, quad F_s=-K_s e_s-B_s dot(e)_s . $ <pp>
Con scala unitaria, offset costante e guadagni uguali, $e_m=-e_s$. Le azioni in assi concordi sono opposte con lo stesso modulo, come una molla e uno smorzatore fra le estremità. La sensazione include la dinamica del robot. Con guadagni diversi cambiano scala e risposta. Un dispositivo remoto non retroazionabile può impedire che il contatto si traduca in moto osservabile.

Nel secondo schema il master applica $F_m=F_"sensor"$ col verso del segnale di ritorno di p. 71, mentre rimane il PD remoto. La misura in punta rende più direttamente il contatto esterno. L’anello attraversa inseguimento del moto, ambiente e ritorno della forza. Guadagno elevato e ritardo spiegano la maggiore vulnerabilità segnalata a p. 72.
== Prima matrice ibrida e impedenza trasmessa
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 73-90 / loc. 73-90")

Per l’analisi multicanale si mantengono le variabili delle pp. 78–87. I simboli maiuscoli indicano trasformate di Laplace a condizioni iniziali nulle. L’operatore applica $F_h$, l’ambiente riceve $F_e$, con velocità $V_h,V_e$ orientate verso il compito remoto. La potenza netta nel tempo è $F_h v_h-F_e v_e$ usando le forze istantanee. La matrice con elementi maiuscoli è definita da
$ vec(F_h,V_h)=mat(H_11,H_12;H_21,H_22) vec(V_e,-F_e). $ <ibrida>
Con $F_e=0$ si leggono $H_11=F_h/V_e$ e $H_21=V_h/V_e$, rispettivamente impedenza parassita e trasmissione del moto. Con $V_e=0$ si leggono $H_12=-F_h/F_e$ e $H_22=-V_h/F_e$, ritorno della forza e mobilità parassita. Le unità delle diagonali sono impedenza e ammettenza. I termini incrociati sono adimensionali.

Terminando con $F_e=Z_e V_e$ si ricavano $F_h=(H_11-H_12 Z_e)V_e$ e $V_h=(H_21-H_22 Z_e)V_e$. Dove il secondo operatore è invertibile,
$ Z_t=(H_11-H_12 Z_e)(H_21-H_22 Z_e)^(-1). $ <zt>
L’ideale è $Z_t=Z_e$. Per il caso scalare, imponendolo per ogni ambiente, il confronto dei coefficienti dà $H_11=H_22=0$ e $H_21=-H_12$. Per moto e forza unitari servono $H_21=1$, $H_12=-1$. In più dimensioni l’ordine dei fattori conta. La p. 88 scrive $H_21 Z_e=Z_e(-H_12)$, mentre da @zt segue $-H_12 Z_e=Z_e H_21$ con diagonali nulle. Coincidono nel caso scalare.
== Porte coniugate e seconda matrice ibrida
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 91-95 / loc. 91-95   •   08a_Positive_Realness_Notes.pdf · orig. 1-2 / loc. 1-2")

La p. 92 esplicita due sorgenti esogene. Le frecce di velocità sono entrambe rivolte a destra. Sul lato ambiente la potenza uscente dal teleoperatore è positiva per $F_e v_e>0$.
#ill("porte", 92%, [Rete a due porte con le due terminazioni · 08, p. 92 · Hashtrudi-Zaad e Salcudean, 2001]) <fig-porte>
Con $F_h=F_h^* - Z_h V_h$ e $F_e=F_e^*+Z_e V_e$, la misura dell’impedenza trasmessa impone $F_e^*=0$. Nella rappresentazione di impedenza le velocità entranti formano $(V_h,-V_e)^T$. L’ammettenza inverte la relazione quando possibile.
$ vec(F_h,F_e)=Z vec(V_h,-V_e), quad vec(V_h,-V_e)=Y vec(F_h,F_e). $ <imm>
La rappresentazione ibrida di p. 94 sceglie un ingresso per porta e scambia la variabile sul lato remoto rispetto alla forma d’impedenza.
$ vec(F_h,-V_e)=mat(h_11,h_12;h_21,h_22) vec(V_h,F_e), quad vec(V_h,F_e)=G vec(F_h,-V_e). $ <ibridabis>
In tutte queste rappresentazioni di immittenza (_immittance_) il prodotto scalare ingresso–uscita dà la potenza entrante. Non si può copiare direttamente la matrice maiuscola di @ibrida in @ibridabis.
== Realtà positiva e passività della rete
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 96-100 / loc. 96-100   •   08a_Positive_Realness_Notes.pdf · orig. 1-6 / loc. 1-6")

Per il sistema lineare tempo-invariante (LTI) delle note 08a scriviamo $Y=P U$ con variabili coniugate. Per fasori di picco $u=A cos(omega t+alpha)$, $y=B cos(omega t+beta)$ il prodotto contiene un termine a frequenza doppia e uno costante. Mediando su un periodo resta $A B cos(alpha-beta)/2$. Nel caso vettoriale la parte reale del prodotto complesso si ottiene mediando con il coniugato.
$ overline(p)=1/2 "Re"(hat(u)^H P hat(u))=1/2 hat(u)^H H_P hat(u), quad H_P=(P+P^H)/2 . $ <herm>
Con fasori efficaci il fattore $1/2$ scompare. $H$ in apice indica trasposta coniugata. Per ogni fasore la media è non negativa esattamente quando $H_P$ è semidefinita positiva. Sulla retta immaginaria dove $P$ è finita, per una rete a due porte ciò equivale ai due minori diagonali non negativi e al determinante non negativo.
$ "Re" p_11>=0, quad "Re" p_22>=0, quad 4 "Re" p_11 "Re" p_22>=abs(p_12+overline(p_21))^2 . $ <prmat>
Il caso diagonale di p. 100 segue dalla semplificazione a p. 97. Per la rete accoppiata le sole diagonali non bastano.

*Integrazione dalla nota 08a.* La realtà positiva (_positive realness_, PR) di una matrice reale-razionale richiede analiticità per $"Re" s>0$ e parte hermitiana semidefinita positiva in tutto quel semipiano. Con variabili coniugate caratterizza la passività ingresso–uscita LTI nelle ipotesi della nota. La stabilità interna richiede anche una realizzazione senza modi instabili nascosti. I poli finiti sull’asse immaginario devono essere semplici con matrici residue hermitiane semidefinite positive.

Perché compare il semipiano aperto? Con energia iniziale nulla, $W(t)>=0$. Per $sigma>0$ e $P_"in"=dot(W)$ l’integrazione per parti dà
$ J_sigma(T)=integral_0^T e^(-2sigma t) P_"in"(t) dif t=e^(-2sigma T) W(T)+2sigma integral_0^T e^(-2sigma t)W(t) dif t >=0 . $ <pesata>
Se il termine al bordo svanisce e le trasformate esistono, $u_sigma=e^(-sigma t)u$ ha trasformata $U_sigma=U(sigma+j omega)$. Per Parseval,
$ J_sigma=1/(2pi) integral_(-infinity)^infinity U_sigma^H H_P(sigma+j omega) U_sigma dif omega . $ <parseval>
Un solo integrale non negativo non dimostra da solo la condizione puntuale. Per $sigma<0$ si perde anche il segno dell’integrale di @pesata.

Per una funzione scalare propria reale-razionale ridotta, il test equivalente richiede assenza di poli nel semipiano destro aperto, parte reale non negativa su $j omega$ ovunque finita e poli sull’asse semplici con residui reali strettamente positivi. Presso un polo $s_0$ di ordine $m$ con coefficiente principale $abs(a)e^(j phi)$, per $s=s_0+r e^(j theta)$ la parte reale dominante è $abs(a)r^(-m) cos(phi-m theta)$. A destra si può fare un giro completo e trovare segno negativo. Sull’asse è ammesso il semicerchio $-pi/2<theta<pi/2$. Per $m>=2$ basta ancora per trovare segno negativo. Per $m=1$ e residuo $a+j b$ resta $(a cos theta+b sin theta)/r$, che impone $b=0$ e $a>0$.

Così $1/s$ è PR, $1/s^2$ fallisce per il polo doppio e $-1/s$ per il residuo negativo pur avendo parte reale nulla sull’asse fuori dall’origine. Anche un sistema stabile come $1/(s+1)^2$ può fallire, dato che $(1-omega^2)/(1+omega^2)^2$ è negativo per $abs(omega)>1$.
== Stabilità assoluta e trasparenza perfetta
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. 101-112 / loc. 101-112")

La stabilità assoluta riguarda ogni coppia di terminazioni passive, a differenza dell’analisi con $Z_h,Z_e$ fissate. Per la rete lineare a due porte scalari delle slide, il criterio di Llewellyn richiede diagonali PR e, ponendo $z=p_12 p_21!=0$, per ogni frequenza
$ eta(omega)=-cos(arg z)+(2 "Re" p_11 "Re" p_22)/abs(z) >=1 . $ <llew>
La forma della p. 102 contiene $-"Re"(z)/abs(z)$. La p. 103 sostituisce $z=abs(z)e^(j phi)$, da cui $-cos phi$. Il primo contributo dipende dalla fase dell’accoppiamento reciproco, il secondo dalla dissipazione disponibile. Moltiplicando per $abs(z)>0$ si ottiene $2 "Re" p_11 "Re" p_22>="Re" z+abs(z)$. La forma normalizzata non è definita a prodotto nullo. Non si assegna un valore arbitrario a $eta$.

#nota("Derivazione ricostruita")[Sviluppando il quadrato in @prmat si ottiene $abs(p_12)^2+abs(p_21)^2+2 "Re" z>=2 abs(z)+2 "Re" z$. La condizione di passività della rete implica quindi la disuguaglianza di Llewellyn. Il controllo di stabilità assoluta non esige in generale quella stessa disuguaglianza matriciale.]

*Derivazione ricostruita dalle pp. 104–108.* A frequenza fissata poniamo $d_h="Re" p_11$, $d_e="Re" p_22$, $phi=arg z$. Il criterio impone $d_h d_e>=abs(z)(1+cos phi)/2$. Se $phi=0$ serve un prodotto dissipativo almeno pari al modulo dell’accoppiamento. Per $phi=pi$ basta il prodotto nullo per raggiungere la soglia. A fase e dissipazioni costanti, raddoppiare $abs(z)$ dimezza il secondo termine di @llew. Se una sola delle due dissipazioni è nulla, aumentare l’altra non sposta il parametro. Questa è una lettura puntuale. Occorre ripetere il controllo sull’intero spettro.

Per $eta>1$ a tutte le frequenze la p. 109 descrive margine positivo. L’uguaglianza tocca il limite. Secondo la p. 109, se il parametro scende sotto uno anche a una sola frequenza esiste una coppia di terminazioni passive capace di destabilizzare la rete. Questo non prova instabilità per l’operatore specifico. Le pp. 101–109 usano le due condizioni congiunte come criterio di stabilità assoluta e non ne sviluppano la dimostrazione generale.

Con la sorgente esogena remota disattivata, @ibridabis e la terminazione $F_e=Z_e V_e$ danno $(1+h_22 Z_e)V_e=-h_21 V_h$. Inserendo il risultato nella prima riga,
$ Z_("to")=F_h/V_h=(h_11+Delta_h Z_e)/(1+h_22 Z_e), quad Delta_h=h_11 h_22-h_12 h_21 . $ <zto>
Per la trasmissione unitaria $h_11=h_22=0$, $h_12=1$, $h_21=-1$. Risultano $F_h=F_e$, $V_h=V_e$ e $Z_("to")=Z_e$. Il prodotto incrociato è −1. In @llew resta $-cos pi=1$, senza contributo dissipativo. È il limite marginale del criterio. Con ritardi e incertezze si comprende perché sia utile osservare direttamente l’energia scambiata.
#ripasso

*Quale prova distingue ritardo e attenuazione?* A frequenza fissata un ritardo puro ruota il punto di Nyquist lasciandone il raggio immutato. Un guadagno positivo cambia il raggio.

*Come riconoscere un errore di segno nella matrice ibrida?* Scrivere prima ingressi e uscite, poi imporre $V_e=V_h$ e $F_h=F_e$. I termini incrociati hanno segni diversi nelle due convenzioni.

*Che cosa garantiscono due diagonali PR?* Descrivono le porte disaccoppiate. Per la passività della rete serve anche il termine fuori diagonale, per la stabilità assoluta si controlla l’accoppiamento con @llew.
