#import "../stile.typ": *
#pagebreak(weak: true)
= Controllare l’energia e rendere il contatto <cap-H>

Il capitolo precedente ha mostrato che un ritardo nel canale può rendere attivo uno schema di teleoperazione che senza ritardo sarebbe solo trasparente. Qui si percorre la strada opposta rispetto al progetto a parametri fissi: si misura durante il funzionamento quanta energia è passata dalle porte e si dissipa solo quella in eccesso. Si vedrà poi che cosa succede con il ritardo, come un indizio cutaneo possa sostituire o completare la forza articolare, e come un calcolatore costruisca il contatto con un oggetto che non esiste.

== Che cosa significa che un sistema è passivo?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 1–7. Approfondimento: 09a, 09b")

L’immagine di partenza è una molla compressa. La mano compie lavoro, la molla lo conserva come energia potenziale $E(0)=k x_0^2/2$ e al rilascio lo restituisce. Può restituirne 2, 5 o tutti i 10 J accumulati, ma non 15 J: per farlo dovrebbe creare energia. Un sistema passivo può quindi immagazzinare e cedere energia; ciò che non può fare è cederne più di quella che aveva all’inizio o che ha ricevuto.

Per una porta si misurano due variabili coniugate, forza $f$ e velocità $v$, il cui prodotto è una potenza in watt. Con la convenzione $f v>0$ quando la potenza entra nella rete,
$ E(0)+integral_0^t f(tau)v(tau) dif tau>=0 quad forall t>=0 " e per ogni ingresso ammissibile". $ <passiva1>
L’ipotesi «per ogni ingresso» è essenziale. Osservare un saldo non negativo in una prova mostra che quella traiettoria non ha estratto energia in eccesso, non che il sistema sia passivo. Per una rete a $M$ porte, ciascuna con la propria coppia coniugata, si sommano le potenze prima di integrare:
$ E(0)+integral_0^t sum_(i=1)^M f_i (tau)^T v_i (tau) dif tau>=0 quad forall t>=0 . $ <multi>
Il prodotto $f_i^T v_i$ è la potenza istantanea scambiata alla porta $i$; il suo integrale è l’energia netta fornita attraverso quella porta. Una porta può essere in attivo e un’altra in passivo: conta la somma.

La p. 4 ricorda tre proprietà. Un sistema passivo ha l’uscita di energia limitata da quanto ha accumulato. L’interconnessione di due sistemi passivi è ancora passiva. La retroazione di due sistemi passivi è stabile. Quest’ultima frase va letta con la sua precisione: la passività garantisce che l’energia accumulata nel complesso non cresca senza apporti esterni, da cui limitatezza se la funzione di accumulo limita gli stati. La convergenza a zero richiede in più dissipazione stretta o condizioni di osservabilità, che la slide non enuncia.

La teleoperazione (p. 7) è una catena: operatore umano, teleoperatore, ambiente. L’ambiente si assume passivo e l’operatore si modella anch’esso come passivo. È allora sufficiente rendere passivo il teleoperatore, visto come rete a due porte $(f_h,v_h)$ e $(f_e,-v_e)$. La condizione è sufficiente, non necessaria, e l’ipotesi sull’operatore è un modello: una persona può compiere lavoro attivamente, ma si assume che non lo faccia in modo correlato con il moto così da sostenere un’oscillazione.

#nota("Convenzione nella figura di p. 3")[La figura chiama $P=F v$ «potenza fornita all’esterno» e poi richiede $integral P>=-E(0)$. Le due cose non sono compatibili: la disuguaglianza vale se $P$ è la potenza *entrante* nel sistema; per la potenza uscente si scrive $integral P_"out"<=E(0)$. Gli esempi numerici a destra, con $E_"out"=-10$ J ammesso e $-15$ J vietato, usano in effetti il saldo entrante. Nella dispensa $f v$ è sempre positiva se entra.]

== Come si osserva la passività mentre il sistema funziona?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 8–12. Hannaford e Ryu, 2002 (09a); Ryu, Kwon e Hannaford, 2004 (09b)")

Il controllo di passività nel dominio del tempo (_Time-Domain Passivity Control_, TDPC) sostituisce la condizione, difficile da dimostrare per un modello incerto, con un conto eseguito campione per campione. Si assumono energia iniziale nulla (all’inizio dell’interazione non c’è deflessione né errore di forza), forze e velocità misurabili e un periodo di campionamento $Delta T$ molto più breve della dinamica del sistema. L’osservatore di passività (_Passivity Observer_, PO) di una porta è
$ E_"PO" (n)=Delta T sum_(k=0)^n f(k)v(k) . $ <po>
Con $f$ in N, $v$ in m/s e $Delta T$ in s il risultato è in J. Se $E_"PO">=0$ il sistema ha immagazzinato o dissipato; se $E_"PO"<0$ ha generato $E_"gen"=-E_"PO"$, possibile inizio di instabilità. Il controllore di passività (_Passivity Controller_, PC) si attiva allora per dissipare *solo* quell’eccesso. Per due porte il saldo è la somma delle potenze riferite allo stesso istante,
$ E_"obs" (n)=Delta T sum_(k=0)^n [f_1(k)v_1(k)+f_2(k)v_2(k)] . $
Se si mette un PC a una sola porta può capitare che l’energia sia generata dall’altra mentre la porta controllata è ferma, $v_1=0$: un damper fermo non dissipa nulla, qualunque sia il suo coefficiente. Perciò serve un PC per porta (p. 10).

Matematicamente la disuguaglianza si può ripristinare in due modi: ridurre l’energia che esce dalla porta attiva, oppure far assorbire di più alla porta passiva. La slide 11 scarta il secondo. Se davanti alla porta passiva c’è una sorgente ideale di sforzo o di flusso, aumentare l’assorbimento fa crescere senza limite l’energia prelevata dalla sorgente, anche se il saldo risulta formalmente corretto. Si agisce quindi sulla porta attiva, riconosciuta dal segno di $f v$: negativo se sta cedendo energia, non negativo se assorbe o non scambia (p. 12).

== Dove si mettono osservatore e controllore?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 13–15 e 18–26. Ryu, Kwon e Hannaford, 2004 (09b, §V)")

L’energia entra ed esce da un sistema meccanico attraverso gli attuatori. Le forze e velocità con l’operatore e l’ambiente sono misurabili ma non direttamente comandabili. Le strutture meccaniche di master e slave sono dissipative per natura; l’unico blocco che può diventare attivo è il controllore bilaterale, cioè software e comunicazione. È dunque sufficiente rendere passivo quello, osservando le coppie $(f_m,v_m)$ e $(f_s,v_s)$, dove $f_m,f_s$ sono le forze comandate ai motori e $v_m,v_s$ le velocità agli attuatori.
#ill("h-posizione", 100%, [Il PO legge in tempo reale le quattro grandezze alle due porte del controllore bilaterale e ne accumula la potenza. Fonte 09, p. 22.]) <fig-h-po>
La @fig-h-po va letta dall’alto: la catena fisica ha cinque blocchi, il riquadro inferiore è il calcolo. La somma $W(n)$ delle potenze è moltiplicata per $Delta T$ solo per ottenere joule. La nota del riquadro è importante: all’iterazione $n$ il PC non fa ancora parte del conto, perché il suo coefficiente si calcola a partire dal valore corrente del PO.

Il tipo di PC dipende dalla causalità. Un motore con la sua meccanica riceve forza e produce moto (ammettenza); il controllore bilaterale, complementare, riceve velocità e produce forza (impedenza): si comporta come un’impedenza virtuale. Il PC deve perciò *modificare la forza* lasciando invariata la velocità, cioè essere un elemento in serie, uno smorzatore virtuale:
$ f_"out"=f_"in"+alpha v, quad alpha>=0, quad P_"PC"=(f_"out"-f_"in")v=alpha v^2>=0 . $ <pcserie>
$alpha$ è in N s/m. L’elemento non può generare energia. Negli schemi a blocchi (p. 26) la forza nominale e quella del PC entrano in uno stesso nodo sommatore e *sembrano* in parallelo; dal punto di vista delle porte il controllore è in serie, perché altera lo sforzo e non il flusso. Il segno positivo dipende dalla convenzione di forza entrante nella rete: la reazione che la mano avverte contiene il termine frenante con segno opposto.

La figura seguente fissa gli indici: le porte interne 2 e 3 affacciano il controllore bilaterale $N$, le esterne 1 e 4 sono quelle dopo i due PC. Le velocità sono entranti da entrambi i lati.
#ill("pc", 62%, [Due controllori di passività in serie, con causalità di impedenza. Fonte 09, p. 14.]) <fig-pc>
Le velocità non cambiano attraversando un PC in serie, $v_1=v_2$ e $v_4=v_3$. Le forze invece sono
$ f_1=f_2+alpha_1 v_2, quad f_4=f_3+alpha_2 v_3 . $ <serie>
L’obiettivo è la passività della rete complessiva, controllori inclusi: $sum_(k=0)^n [f_1 v_1+f_4 v_4]>=0$ per ogni $n$.

== Come si calcola il PO senza un anello algebrico?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 16–17")

Al passo $n$ le forze corrette $f_1(n),f_4(n)$ non esistono ancora, perché dipendono da $alpha_1,alpha_2$ che a loro volta dipendono dal saldo. Si spezza il circolo usando la storia già corretta fino a $n-1$ e le forze nominali del passo corrente. Da qui in avanti $W$ indica una *somma di potenze* in W; l’energia in joule è $Delta T W$.
$ W_"prev"=sum_(k=0)^(n-1)[f_1(k)v_1(k)+f_4(k)v_4(k)], quad W(n)=W_"prev"+P_L+P_R . $ <storia>
con $P_L=f_2(n)v_2(n)$ e $P_R=f_3(n)v_3(n)$. A $n=0$ la somma vuota vale zero. Dopo l’intervento il saldo è
$ W_"corr" (n)&=W_"prev"+(f_2+alpha_1 v_2)v_2+(f_3+alpha_2 v_3)v_3 \
  &=W(n)+alpha_1 v_2^2+alpha_2 v_3^2>=0 . $ <corretto>
La minima dissipazione, quando $W(n)<0$, porta il saldo esattamente a zero: $alpha_1 v_2^2+alpha_2 v_3^2=-W(n)$. Al campione successivo si memorizza $W_"prev"=W_"corr" (n)$, non il valore nominale.

*Nota sulle unità.* Se invece di $W$ si conserva l’energia $E=Delta T W$, la condizione è $E+Delta T alpha v^2=0$, cioè $alpha=-E/(Delta T v^2)$. Omettere $Delta T$ cambia di tre ordini di grandezza il coefficiente a 1 kHz.

=== Esempio numerico: una porta, cinque campioni
Il seguente tracciato è costruito per la dispensa. Si considera una porta con $Delta T=1$ ms, stato iniziale nullo, e si applica la correzione solo quando il saldo diventa negativo. $W$ è il saldo nominale $W_"prev"+f v$; l’energia corretta in mJ coincide numericamente con il saldo corretto in W.
#table(columns:(.4fr,.7fr,.8fr,.9fr,.8fr,.9fr,.9fr,1fr),[$n$],[$f$ (N)],[$v$ (m/s)],[$f v$ (W)],[$W$],[$alpha$ (N s/m)],[$f_"out"$ (N)],[$W_"corr"$],
[0],[2],[0,5],[1],[1],[0],[2],[1],
[1],[3],[0,4],[1,2],[2,2],[0],[3],[2,2],
[2],[4],[−0,5],[−2],[0,2],[0],[4],[0,2],
[3],[3],[−0,5],[−1,5],[−1,3],[5,2],[0,4],[0],
[4],[1],[−0,2],[−0,2],[−0,2],[5],[0],[0])
Al campione 2 la porta cede energia ma il PC resta spento: sta restituendo quella immagazzinata nei primi due. Al campione 3 mancano 1,3 mJ; si ha $alpha=1,3/(0,5)^2=5,2$ N s/m e la forza scende a $3+5,2 dot (-0,5)=0,4$ N, ancora concorde con quella nominale. Al campione 4, senza più credito, la forza viene annullata: è il massimo intervento che non inverte il verso.

== Quale porta deve dissipare?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 27–42. Ryu, Kwon e Hannaford, 2004 (09b, §IV)")

Assumiamo $W_"prev">=0$, garantito dal passo precedente. I casi si distinguono con il segno di $W$, $P_L$ e $P_R$.

*Caso 1: $W>=0$.* Nessun PC, $alpha_1=alpha_2=0$, anche se una porta sta erogando. La rete può restituire energia accumulata.

*Casi 2 e 3: $W<0$ e una sola porta attiva.* Tutto il deficit va alla porta che eroga:
$ (alpha_1,alpha_2)=cases((-W\/v_2^2\,0) & "se " P_L<0<=P_R, (0\,-W\/v_3^2) & "se " P_R<0<=P_L .) $ <singola>
Nel primo caso la potenza sinistra corretta vale $P_L-W=-(W_"prev"+P_R)<=0$: l’emissione è ridotta ma non invertita. A destra vale il ragionamento simmetrico.

*Caso 4: $W<0$ ed entrambe le porte attive.* L’equazione $alpha_1 v_2^2+alpha_2 v_3^2=-W$ è una sola con due incognite. Il vincolo fisico è che il PC riduca la potenza uscente senza cambiarne il verso: $P_L<=f_1 v_1<=0$ e $P_R<=f_4 v_4<=0$, ossia lo smorzamento massimo azzera la forza. La scelta delle slide dà priorità alla porta sinistra; 09b segnala che sono possibili altre ripartizioni, per esempio proporzionali alle velocità. Il massimo a sinistra è $alpha_1=-f_2/v_2$, che dà $f_1=0$. Sia $S=W_"prev"+P_R$ il saldo che resterebbe annullando tutta l’uscita sinistra.
$ (alpha_1,alpha_2)=cases((-f_2\/v_2\,-S\/v_3^2) & "se " S<0 " (caso 4.1)", (-W\/v_2^2\,0) & "se " S>=0 " (caso 4.2)".) $ <doppia>
Nel caso 4.1 neppure azzerare la forza sinistra basta; resta un deficit $S$ da dissipare a destra e la potenza residua è $f_4 v_4=P_R-S=-W_"prev"<=0$, quindi il verso è rispettato. Nel caso 4.2 il credito precedente copre tutta l’uscita destra e basta frenare parzialmente a sinistra, con $f_1 v_1=-S<=0$. Poiché $W=S+P_L$, sostituendo si verifica subito che in entrambi i rami il saldo corretto è nullo o non negativo.
#ill("h-casi", 100%, [Tavola riassuntiva dei casi: condizioni sul saldo e sulle potenze, controllore da attivare e coefficienti. Le frecce rosse indicano energia uscente dalla rete. Fonte 09, p. 42.]) <fig-h-casi>
Due dettagli della @fig-h-casi meritano attenzione. La condizione dei casi 4.1 e 4.2 è scritta $W(n-1)+f_3 v_3$: perché i conti tornino, $W(n-1)$ deve essere il saldo *corretto* del passo precedente, cioè $W_"prev"$, e non il PO nominale di $n-1$. Inoltre la tavola assegna le disuguaglianze strette $<0$ e $>0$ e non dice nulla per $S=0$: dalle formule i due rami coincidono ($f_1=0$, $alpha_2=0$), perciò il caso di frontiera è innocuo.

#nota("Denominatori, velocità piccole e saturazione")[Una potenza strettamente negativa implica velocità diversa da zero, quindi nei casi attivi il denominatore non è nullo; non si deve calcolare $0\/0$ nei casi inattivi. Per velocità molto piccole $alpha$ diventa enorme e la forza richiesta, $alpha v$, resta limitata a $-f$ solo grazie al vincolo di non inversione. Nel programma reale servono una soglia sulla velocità e la saturazione dell’attuatore; se la dissipazione viene limitata, il saldo da memorizzare deve usare la forza *effettivamente* applicata, così il deficit residuo è recuperato più tardi. Le slide non fissano soglie: questa regola è un’integrazione.]

Il disegno si estende a $M$ porte: un PC per porta, attivato quando il saldo è negativo e quella porta eroga, con una regola di ripartizione. 09b osserva che il numero di combinazioni cresce come $2^M$; la regola di priorità si può però applicare in cascata, azzerando una porta per volta finché il saldo è coperto. La causalità di ammettenza si tratta in modo duale, con un PC in parallelo che sottrae una quota di flusso, $v_"out"=v_"in"+beta f$.

=== Esempio numerico: quattro stati a due porte
Si prendano $v_2=v_3=1$ m/s, $f_2=-3$ N, $f_3=-2$ N, $Delta T=1$ ms: le due porte erogano insieme 5 W. Cambia solo il credito accumulato. Sono quattro stati alternativi, non quattro campioni consecutivi.
#table(columns:(1fr,1fr,1fr,1.3fr,.8fr,.8fr),[$W_"prev"$ (W)],[$W$],[$S$],[$(alpha_1,alpha_2)$],[$f_1$ (N)],[$f_4$ (N)],
[6],[1],[4],[(0; 0)],[−3],[−2],
[4],[−1],[2],[(1; 0)],[−2],[−2],
[2],[−3],[0],[(3; 0)],[0],[−2],
[1],[−4],[−1],[(3; 1)],[0],[−1])
Nell’ultima riga mancano 4 mJ: annullare la forza sinistra ne recupera 3, il millijoule restante richiede la porta destra. Nella seconda riga il PC sinistro toglie un terzo della forza e tutto il credito viene speso.

== Che cosa si rompe quando la comunicazione è ritardata?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 43–48. Franken et al., 2011 (09c, p. 743)")

Si isoli il canale, a energia iniziale nulla, e si prenda ora $v_s$ positiva nel verso dello slave, da cui il segno meno nella potenza. Senza ritardo $v_s=v_m$ e $f_m=f_s$, quindi
$ E_"ch" (t)=integral_0^t [f_m v_m-f_s v_s] dif tau=integral_0^t [f_s v_m-f_s v_m] dif tau=0 , $
il canale è passivo e senza perdite. Con ritardo $T_1$ sul moto e $T_2$ sulla forza, $v_s (t)=v_m (t-T_1)$ e $f_m (t)=f_s (t-T_2)$:
#ill("h-canale", 82%, [Canale a due porte con ritardo di andata e di ritorno. Fonte 09, p. 45.]) <fig-h-canale>
$ E_"ch" (t)=integral_0^t [f_s (tau-T_2)v_m (tau)-f_s (tau)v_m (tau-T_1)] dif tau . $ <ritardo>
I due termini non si cancellano più. La garanzia è persa, anche se non ogni traiettoria genera energia.

*Esempio costruito.* Con un solo campione di ritardo in ciascun verso, $Delta T=10$ ms e segnali nulli prima dell’istante iniziale:
#table(columns:(.4fr,1fr,1fr,1fr,1fr,1.2fr,1fr),[$k$],[$v_m$ (m/s)],[$f_s$ (N)],[$f_m$],[$v_s$],[$f_m v_m-f_s v_s$ (W)],[$E_"ch"$ (mJ)],
[0],[0,1],[0],[0],[0],[0],[0],
[1],[0,1],[2],[0],[0,1],[−0,2],[−2],
[2],[−0,1],[4],[2],[0,1],[−0,6],[−8],
[3],[−0,1],[4],[4],[−0,1],[0],[−8],
[4],[0],[2],[4],[−0,1],[0,2],[−6])
Il saldo resta negativo: il canale ha consegnato 8 mJ che nessuno vi aveva immesso.

C’è un secondo problema, più profondo. Il PO richiede le quattro grandezze *dello stesso istante*. Con ritardo di ritorno di $d_"SM"$ campioni il master può calcolare soltanto
$ tilde(E)_"obs" (k)=Delta T sum_(i=0)^k [f_m (i)v_m (i)+f_s (i-d_"SM")v_s (i-d_"SM")] , $ <asincrono>
con entrambe le potenze orientate verso l’interno. Questa non è l’energia di alcun sistema fisico in un istante: combina intervalli diversi. Il difetto non è solo che il dato arriva tardi, ma che il saldo globale non è più osservabile localmente in tempo reale.

La p. 47 ricorda che Hannaford e Ryu (2002) stabilizzarono un’interfaccia aptica con 15 ms di ritardo computazionale. È una prova sperimentale su un sistema a una porta, non un limite di stabilità per la teleoperazione con ritardo di comunicazione.

== Come si rende osservabile l’energia con il ritardo?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 48–52. Franken et al., 2011 (09c, pp. 743–746); 09d_Notes.docx")

L’approccio di passività nel dominio del tempo per canali ritardati (_Time-Domain Passivity Approach_, TDPA) evolve in tre passi (p. 48). Artigas et al. (2008) modellano il canale come serbatoio e ne stimano l’energia entrante e uscente, con un PO per verso; serve una stima del ritardo. Ryu e Preusche (2007) separano per ogni porta l’energia in ingresso $E_"in"$ da quella in uscita $E_"out"$ e trasmettono il valore di $E_"in"$ all’altro lato. Ryu, Artigas e Preusche (2010) uniscono le due idee con due osservatori simmetrici che tengono conto dell’energia già dissipata. Il vincolo causale comune è
$ E_"out" (t)<=E_"in"^"ricevuta" (t) : $
da un lato si può erogare solo ciò che è già arrivato dall’altro. Poiché un pacchetto *è* una quantità di energia, un ritardo variabile o la perdita di un pacchetto possono solo ridurre il credito, non crearne.

*Esempio costruito.* Il master immette nei primi due campioni 5 e 4 mJ. Con un campione di ritardo lo slave riceve 0, 5, 4, 0 mJ e chiede di spendere 2, 2, 7, 1 mJ. Al passo 0 non ha credito e il PC taglia tutti i 2 mJ; al passo 1 riceve 5 e ne spende 2 (credito 3); al passo 2 riceve 4, dispone di 7 e li spende tutti; al passo 3 non riceve nulla e non può muovere. L’energia tagliata al passo 0 si traduce in un moto o una forza mancante: la passività si paga in trasparenza.

La causalità energetica penalizza anche le forze *generate localmente*. Nella riflessione di impedenza il master calcola la reazione da un modello dell’ambiente, prima che lo scambio corrispondente sia avvenuto allo slave: il PO vede energia senza copertura e il PC riduce la forza predetta (p. 49). Lo stesso vale per vincoli virtuali, controllo condiviso o assistenze predittive (p. 50), come un righello che guida la penna senza che nessuno dall’altra parte abbia «pagato» quella guida. È il passaggio evidenziato di Franken et al., indicato da 09d.

La struttura a due livelli separa due domande (p. 51). Il livello di trasparenza calcola la coppia desiderata $tau_"TL"$ con qualunque legge, anche con modelli. Il livello di passività chiede solo quanta energia è disponibile localmente, indipendentemente da come la richiesta è stata generata, e applica $tau_"PL"$.
#ill("h-serbatoi", 100%, [Architettura a due livelli: sopra il canale informativo fra i livelli di trasparenza, sotto il canale energetico fra i due serbatoi. Fonte 09, p. 52.]) <fig-h-serbatoi>
Ogni lato possiede un serbatoio virtuale di energia (_energy tank_) con livello $H$. La slide ne dà la definizione; la legge di aggiornamento è in Franken et al. (approfondimento): a ogni campione si aggiunge quanto arrivato dall’altro lato, $H^+$, si sottrae l’energia scambiata col dispositivo, $Delta H_I$, e si invia un pacchetto $H^-$ non superiore al disponibile.
$ H(k+1)=H(k)+H^+(k)-Delta H_I (k)-H^-(k) , quad Delta H_I (k)=tau(k)^T Delta q(k) . $
Con coppia mantenuta costante nel periodo, $tau^T Delta q$ è il lavoro esatto, ricavato da sole misure di posizione. Per esempio con $H=10$ mJ, $H^+=4$ mJ, $tau=0,5$ N m, $Delta q=0,02$ rad e $H^-=1$ mJ il livello diventa $10+4-10-1=3$ mJ. Un moto che richiedesse più del contenuto del serbatoio va ridotto. Il master, mosso dall’utente, rifornisce l’insieme.

== Si può restituire il contatto senza forza articolare?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 53–65")

Un’interfaccia cinestetica è un visualizzatore di forze: agisce su forze e spostamenti e può guidare o ostacolare il movimento, pur dando anche una sensazione cutanea attraverso l’impugnatura. Un’interfaccia tattile o cutanea stimola la pelle per trasmettere forza, contatto o forma senza necessariamente muovere l’arto; la varietà dei recettori cutanei la rende difficile da progettare. La p. 56 lo mostra con la stessa superficie curva toccata col dito nudo e con un ditale che ne filtra l’informazione.
#ill("h-sostituzione", 92%, [Teleoperazione con retroazione cinestetica (sinistra) e con sostituzione cutanea (destra): nel secondo caso il ramo di ritorno non agisce sul giunto del master. Fonte 09, p. 58; Pacchierotti et al., 2015.]) <fig-h-sost>
Nella sostituzione sensoriale (_sensory substitution_) il segnale dello slave non pilota i motori del master ma un dispositivo sulla pelle. La @fig-h-sost mostra la differenza: a sinistra il master rileva e attua sul giunto, chiudendo un anello meccanico; a destra il giunto è solo sensore. La p. 59 afferma che, non essendoci forza cinestetica di ritorno, l’anello aptico è intrinsecamente stabile (la frase sulla slide è troncata dopo «intrinsically»). La conclusione vale per l’anello energetico considerato, non per ogni dinamica: lo slave con i suoi anelli locali e l’operatore che reagisce in ritardo a ciò che sente restano sistemi da analizzare. Il prezzo è che l’utente non è più fermato fisicamente dall’ostacolo.

Il passo successivo riguarda l’indossabilità (p. 60).
#ill("h-indossabili", 78%, [Dispositivo a terra (a), esoscheletro vincolato al corpo (b), dispositivo sul polpastrello (c). Fonte 09, p. 60; Prattichizzo et al., 2013.]) <fig-h-indoss>
Nella @fig-h-indoss il punto di reazione si avvicina progressivamente al punto di stimolo. Un dispositivo a terra scarica la reazione sul tavolo e può opporsi al movimento dell’intero braccio; uno sul dorso della mano scarica sul corpo; il ditale scarica sul dito stesso, dunque produce pressione o scorrimento sulla pelle ma nessuna forza netta sull’arto. La p. 61–62 riassume lo schema master–slave con un guanto come dispositivo di ritorno.

L’applicazione guida è la chirurgia mini-invasiva robot-assistita (_Robot-assisted Minimally Invasive Surgery_, RMIS), nella quale il chirurgo perde la palpazione. I leiomiomi uterini sono tumori benigni, subserosi o intramurali, più rigidi del tessuto circostante. La slide riporta prevalenza fino al 15–50% nelle donne oltre i 53 anni e circa 80% di casi sintomatici fra le affette; sono dati riportati nella slide e non verificati qui. Localizzarli male porta a rimuovere per precauzione porzioni ampie di utero, con un costo particolare per le donne in età fertile (pp. 63–65; Doria et al., 2021). La domanda ingegneristica è come far sentire al chirurgo dove cambia la rigidezza.

== Come si riproducono morbidezza e scorrimento?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 66–75; Fani et al., 2018; Doria et al., 2021")

Nel dispositivo indossabile W-FYD (_Wearable Fabric Yielding Display_) una striscia di tessuto elastico passa sul polpastrello ed è avvolta su due rulli mossi da due motori. Con rotazioni *concordi* il tessuto scorre lateralmente sul dito fermo e suggerisce scivolamento. Con rotazioni *opposte* cambia la sua tensione, e quindi la rigidezza apparente. Un sensore a infrarossi misura l’affondamento $h_a$ quando è l’utente a premere (modo attivo, _active touch_). Nel modo passivo (_passive touch_) un meccanismo di sollevamento porta il tessuto contro il dito fermo, di una quota $h_p$: si controllano in modo indipendente rigidezza e forza di pressione. Il dispositivo è impiegato anche come _feel-through_ in realtà aumentata, che lascia percepire l’oggetto reale modificandone la sensazione.

La scelta della rigidezza come informazione poggia sulle misure ex vivo.
#ill("h-exvivo", 100%, [Indentazione di campioni uterini ex vivo e curve forza–affondamento per due uteri (U1, U2): ascissa in mm, ordinata in N. Fonte 09, p. 72.]) <fig-h-exvivo>
Nella @fig-h-exvivo le curve del primo utero restano tutte sotto 1 N a 6 mm. Nel secondo, due siti con inclusioni salgono molto più rapidamente (uno raggiunge 5 N a circa 5,4 mm, lettura dal grafico) mentre il tessuto sano resta vicino a zero. Il rapporto fra forze a pari affondamento è quindi un indizio discriminante. Le curve sono convesse: una sola rigidezza costante le approssima solo in un intervallo.

Il dispositivo è poi inserito in una catena di teleoperazione.
#ill("h-palpazione", 100%, [Il master comanda l’affondamento, lo slave indenta il provino e misura la forza; la rigidezza stimata e scalata pilota il ditale. Fonte 09, p. 73.]) <fig-h-palpazione>
Dalla @fig-h-palpazione: il movimento del master dà $delta_"commanded"$; l’affondamento realizzato si ricava dall’angolo $gamma$ del motore e dal raggio $R$, $delta=R gamma$; con la forza misurata $F$ si stima
$ K'=epsilon_k F/(epsilon_delta delta) , $
dove $epsilon_k$ ed $epsilon_delta$ sono fattori di scala. $K'$ è in N/m se i fattori sono adimensionali; a $delta$ prossimo a zero il rapporto non è definito e nel programma va imposta una soglia (integrazione, non indicata dalla slide). I provini di silicone (p. 74) sono blocchetti con faccia 35 × 35 mm e un’inclusione di diametro 6,5 mm a profondità 5, 10 o 15 mm. La p. 75 riporta che il sistema integrato consente una discriminazione basata sulla morbidezza comparabile a quella ottenuta palpando direttamente. «Comparabile» descrive il compito studiato, non un’equivalenza generale.

Questo è il percorso inverso del CASR di @casr, che misura un’area di contatto per inferire una proprietà meccanica: qui si comanda la meccanica dell’interfaccia per suggerirla.

== Quando il canale cutaneo completa quello cinestetico
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 76–79. Pacchierotti et al., 2015 (09e)")

Nel rinforzo cutaneo (_cutaneous enhancement_) il dispositivo a terra resta. Finché la passività lo consente, la coppia calcolata dal livello di trasparenza è applicata integralmente, $tau_"PLm"=tau_"TLm"$. Quando il livello di passività la riduce, la parte mancante è inviata al dispositivo sulla pelle, che non entra nell’anello cinestetico:
$ tau_c (k)=tau_"TLm" (k)-tau_"PLm" (k) . $ <cutaneo>
Per esempio con $tau_"TLm"=0,6$ N m e $tau_"PLm"=0,2$ N m si ha $tau_c=0,4$ N m equivalenti da rappresentare sulla pelle. La p. 79 propone la forma più generale, valida quando $abs(tau_"PLm")<abs(tau_"TLm")$,
$ tau_c=g(tau_"PLm"/tau_"TLm") tau_"TLm" , quad g:[0,1] arrow RR . $ <cutaneo2>
Con $g(r)=1-r$ si ritrova @cutaneo. La forma richiede $tau_"TLm"!=0$ (garantito dalla disuguaglianza stretta) e rapporto in $[0,1]$, cioè comandi concordi.
#ill("h-cutaneo", 92%, [La differenza fra coppia richiesta e coppia ammessa è convertita da $g$ nel comando cutaneo. Fonte 09, p. 79.]) <fig-h-cutaneo>
La @fig-h-cutaneo mostra dove si preleva il segnale: prima e dopo il livello di passività. Il recupero di trasparenza è percettivo: la coppia meccanica sul giunto resta quella ridotta.

== Vincoli virtuali per l’addestramento chirurgico
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 80–86; Pagnanelli et al., IEEE RAM, 2026 (citato a p. 80)")

La sacrocolpopessi tratta il prolasso degli organi pelvici fissando una rete alla vagina e al promontorio sacrale: accesso, esposizione, preparazione della rete, fissaggio alla vagina, fissaggio al sacro, chiusura. Le difficoltà indicate sono individuare il promontorio, non ledere i vasi, la scarsa visibilità in caso di adiposità e il limitato riscontro visivo (p. 81). Il sistema di addestramento sovrappone due meccanismi.
#ill("h-addestramento", 100%, [Vincoli virtuali di regione proibita (sinistra) e controllo di passività (destra). Fonte 09, p. 82.]) <fig-h-addestr>
Il vincolo virtuale di regione proibita (_Forbidden Region Virtual Fixture_) è una parete software che respinge il punto di interazione:
$ F_"VF"=-K_"VF" bold(d)-B_"VF" bold(v)_r , quad bold(d)=p_"robot"-p_"VF" , $ <vf>
con $K_"VF"$ rigidezza impostata, $B_"VF"$ smorzamento, $bold(v)_r$ velocità del punto di interazione. La slide lega i parametri allo smorzamento fisico $b_h$ dell’interfaccia con $b_h>K_"VF" Delta t\/2+abs(B_"VF")$, la condizione di @parete: a periodo fisso, irrigidire il vincolo consuma margine. Il bilancio energetico somma il lato umano e quello robot, $E_"tot"=E_h+E_r>=0$ con $E_h=integral F_h dot v_h dif t$ ed $E_r=integral F_r dot v_r dif t$.

La costruzione delle pareti segue quattro passi (pp. 83–85). Il manipolatore, in controllo di impedenza cartesiana, percorre un tragitto noto e registra $z(t)$ e $F_z (t)$, ottenendo coppie affondamento–forza etichettate. Una rete generativa avversaria condizionata (_conditional GAN_) produce dati sintetici; il confronto usa distanza di Fréchet (0,02–0,07) e RMSE (0,01–0,06, lettura dalla slide, in N). Un percettrone multistrato riceve forza e affondamento, ha strati da 450, 226 e 162 unità con tangente iperbolica e quattro uscite SoftMax; ottimizzatore Adam, passo $10^(-4)$, lotti da 10, al più 100 epoche con arresto anticipato (pazienza 5). Sono dichiarate accuratezze 0,968 in addestramento e 0,954 in prova, perdite 0,082 e 0,100, e aree ROC di circa 0,999.

Sommando la diagonale della matrice di confusione della p. 84 si ottiene $(225+296+204+238)\/1000=0,963$, che non coincide con lo 0,954 dichiarato in prova. La slide non dice su quale insieme sia calcolata la matrice. La maggior parte degli errori è fra coppie di classi vicine (C2 letta come C1: 17; C3 letta come C4: 12).

Le zone classificate come vasi sono rosse, il grasso è zona sicura, e un algoritmo di visione ne traccia contorni e pareti. Un pixel $(u,v)$ si riporta nello spazio con il modello a foro stenopeico,
$ x=(u-u_0)/f_x d_z , quad y=(v-v_0)/f_y d_z , quad z="costante", $
con $(u_0,v_0)$ centro ottico, $f_x,f_y$ focali in pixel e $d_z$ profondità. Assumere $z$ costante equivale a supporre il piano dei tessuti noto e parallelo al sensore.

#ill("h-commutazione", 100%, [Controllo di passività a commutazione: la forza restituita dipende dalla distanza $d$ rispetto alla soglia $c$. Fonte 09, p. 86.]) <fig-h-commut>
Il controllo «a commutazione» (@fig-h-commut) sceglie la forza nominale: se $d<c$, vicino al vincolo, è la forza virtuale $F_"VF"$; se $d>c$, è la forza $F_"meas"$ del sensore. In entrambi i casi si applica il PC:
$ F_"h,feed"=F_r-alpha v_h , quad alpha=abs(E_"tot")/(v_h^2 epsilon) " quando " E_"tot"<0 . $
Il segno meno corrisponde al verso di reazione verso la mano, coerente con la discussione di @pcserie. L’unità di $alpha$ è N s/m solo se $epsilon$ è un tempo, presumibilmente il periodo di campionamento come in @corretto; la slide non lo definisce, né tratta $v_h=0$ o $d=c$.

#nota("Incongruenza di segno nel vincolo")[La p. 82 scrive $F_"VF"=-K_"VF" d-B_"VF" v_r$ con $d=p_"robot"-p_"VF"$. La p. 86 scrive $F_"VF"=K_"VF" d-B_"VF" v_r$ con $d=p_r-p_("r"_d)$. A parità di definizione di $d$ i termini elastici hanno verso opposto, e un segno positivo su $p_r-p_("r"_d)$ allontanerebbe dal riferimento. La forma con entrambi i termini negativi è quella dissipativa e repulsiva coerente con @unilaterale; per la p. 86 resta un dubbio sulla definizione del riferimento o sul destinatario della forza.]

== Risultati del sistema e dello studio pilota
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 87–88")

I ritardi misurati, media e deviazione standard, sono $7,26 plus.minus 6,09$ ms per l’inseguimento di traiettoria (impedenza cartesiana), $2,67 plus.minus 1,44$ ms per la retroazione di forza (TDPC) e $9,93 plus.minus 6,26$ ms in totale. Le medie si sommano ($7,26+2,67=9,93$); le deviazioni no, coerentemente con contributi quasi indipendenti, $sqrt("6,09"^2+"1,44"^2) approx "6,26"$ ms.
#ill("h-validazione", 74%, [Mappa delle forze nel piano X–Z (assi in m, colore in N), forze comandate e misurate nel tempo, traiettoria lungo X con le fasce del vincolo. Fonte 09, p. 87.]) <fig-h-valid>
La mappa in alto della @fig-h-valid concentra gli impatti (arancio) attorno alla regione del vincolo, fra $x approx 0,51$ e 0,53 m; i punti più lontani hanno forze basse. Il grafico centrale confronta forza comandata (tratteggio) e restituita: la seconda è più bassa nei picchi, effetto atteso della dissipazione, ma la slide non separa questo contributo da altri. Quello inferiore mostra la traiettoria che attraversa ripetutamente la fascia.

Lo studio pilota coinvolge nove ginecologi, due esperti e sette in formazione. Il punteggio di usabilità SUS è 85 (79 per gli esperti, 87 per gli altri; la media pesata $(2 dot 79+7 dot 87)\/9=85,2$ è coerente). Il questionario ha dieci domande su scala da 1 a 5, alcune formulate in positivo e altre in negativo. Il punteggio si ricostruisce con la regola SUS: per le voci positive (2, 4, 6, 9, 10) si prende risposta $-1$, per le negative (1, 3, 5, 7, 8) $5-$risposta, si somma e si moltiplica per 2,5. Con le medie della slide, $2,5 dot (16,4+17,6)=85,0$. Le voci sono adattate al sistema, quindi il confronto con le soglie di letteratura va preso con cautela.
#table(columns:(2.6fr,.8fr,2.6fr,.8fr),[Voce (1–5)],[Media],[Voce (1–5)],[Media],
[1. Inutilmente complesso],[1,0 ± 0,0],[6. Segnali sufficienti a distinguere zone],[3,9 ± 0,6],
[2. Facile da usare],[4,4 ± 0,7],[7. Segnali difficili da interpretare],[1,5 ± 0,5],
[3. Serve supporto tecnico],[2,1 ± 0,7],[8. Segnali poco rilevanti],[1,7 ± 0,5],
[4. Sicurezza nell’uso],[3,5 ± 1,1],[9. Potenziale di supporto didattico],[4,7 ± 0,5],
[5. Troppa incoerenza],[1,1 ± 0,3],[10. Fiducia in una versione finale],[4,9 ± 0,3])
Il carico di lavoro NASA-TLX (_Task Load Index_, 0–100) dà: richiesta mentale 47,8 ± 21,05; fisica 3,9 ± 4,6; pressione temporale 0,7 ± 1,6; prestazione percepita 65,6 ± 24,6; sforzo 37,8 ± 18,7; frustrazione 8,9 ± 17,3. Sono valutazioni soggettive di pochi utenti: descrivono accettazione e carico, non l’efficacia dell’addestramento.

== W-FYD AIR: attuazione pneumatica
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 90–96; Pagnanelli et al., IEEE RA-L, 2025")

La p. 90 annuncia un simulatore più realistico, con pareti ricostruite da nuvole di punti mediante _alpha shapes_, e un nuovo ritorno cutaneo. Il W-FYD originale misura 100 × 60 × 36 mm e pesa 100 g (p. 91); la versione AIR misura 78 × 45 × 37 mm e pesa 56 g.
#ill("h-pneumatico", 100%, [Il servomotore con albero a camme è sostituito da una sacca di silicone gonfiata da una pompa esterna, che solleva il telaio. Fonte 09, p. 92.]) <fig-h-pneum>
Nel modo passivo (@fig-h-pneum) il gonfiaggio porta il tessuto contro il dito e lo sgonfiaggio riporta il telaio in posizione. Nel modo attivo i due motori restano: posto $theta=-theta_1=theta_2$, $theta>0$ tende e $theta<0$ rilassa, con un doppio anello di posizione e corrente. La caratteristica da riprodurre è $F(delta)=lambda delta^beta$; il dispositivo si comporta come $F=sigma(theta)delta$ con rigidezza affine nell’angolo. Uguagliando,
$ sigma(theta)=m theta+q , quad lambda delta^beta=(m theta+q)delta arrow.double theta=(lambda delta^(beta-1)-q)/m . $ <fyd>
Servono $m!=0$ e $delta>0$. Per $beta=1$ l’angolo è costante, $(lambda-q)\/m$; per $beta!=1$ va aggiornato a ogni campione con l’affondamento misurato. La p. 93 della slide scrive la prima relazione come $theta=(sigma-q)\/m$.
#ill("h-rigidezza", 100%, [Taratura: rigidezza in modo attivo al variare di $theta$ (sinistra, mm e N) e spostamento in funzione della pressione in modo passivo (destra). Fonte 09, p. 95.]) <fig-h-rigid>
Le rette della @fig-h-rigid, da $theta=0°$ a $90°$, si aprono a ventaglio. La taratura è $sigma=0,002861 theta+0,1108$, con $theta$ in gradi e $sigma$ in N/mm (unità dedotte dal grafico). Per il modo passivo $delta(P)=(P+34,69)\/60,06$; l’unità di $P$ non è dichiarata.

*Esempio.* A $theta=45°$ si ha $sigma=0,240$ N/mm e a 4 mm $F=0,96$ N. Per imitare $F=0,05 delta^2$ (N, mm) a 4 mm serve $theta=(0,05 dot 4-0,1108)\/0,002861=31,2°$. Il campo $0$–$90°$ consente di seguire questa legge solo per $delta$ fra circa 2,2 e 7,4 mm.

Il gonfiaggio è controllato in anello chiuso.
#ill("h-gonfiaggio", 100%, [Errore di pressione, controllore PI con saturazione, comando PWM della pompa e logica dell’elettrovalvola. Fonte 09, p. 94.]) <fig-h-gonf>
Nella @fig-h-gonf l’errore $e=p_r-p_m$ entra in un PI saturato che comanda la pompa quando la valvola è aperta; la logica a stati sulla valvola decide se gonfiare, mantenere o scaricare confrontando $p_m$ con $p_r$. La tensione del tessuto è regolata separatamente dai motori.

Per identificare la catena pressione–spostamento si applica un segnale a frequenza variabile (_chirp_) e si stima un modello autoregressivo con ingresso esogeno, $A(z)y(t)=B(z)u(t)+e(t)$: adattamento 95,66% sui dati di stima e FPE (_Final Prediction Error_) 0,00028014. L’adattamento sui dati di stima non è una validazione su dati nuovi.
#ill("h-bode", 82%, [Modulo del modello identificato: ascissa in rad/s (logaritmica), ordinata in dB. Fonte 09, p. 96.]) <fig-h-bode>
La @fig-h-bode è un passa-basso con guadagno a bassa frequenza di circa 6,5 dB. Due precisazioni rispetto al testo «−3 dB a 3 Hz». Il grafico marca 2,28 rad/s, cioè $2,28\/(2 pi)=0,36$ Hz, non 3 Hz (che sarebbero 18,8 rad/s). Inoltre la linea è tracciata a −3 dB *assoluti*, circa 9,5 dB sotto il guadagno statico. La banda a −3 dB nel senso usuale, cioè a circa 3,5 dB, si legge sotto 1 rad/s, attorno a 0,1–0,15 Hz. Sono letture grafiche; la risposta del modo pneumatico è comunque lenta rispetto a un anello aptico da 1 kHz.

== Il ritorno cutaneo nella teleoperazione di addestramento
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 97–102")

Il Geomagic Touch funziona solo da comando di posizione e il W-FYD AIR restituisce il tatto: senza forza ai giunti dell’utente la slide considera l’anello intrinsecamente stabile, con i limiti già discussi. La logica di p. 97 legge posizione dello strumento, forza di interazione, distanza dal vincolo e un indicatore di collisione, e sceglie fra due modi.

In zona sicura si usa il modo passivo: il rapporto forza–affondamento misurato allo strumento regola la tensione del tessuto, la pressione di riferimento della camera dà il senso di profondità e resta mantenuta finché l’organo terminale è fermo. In zona pericolosa si usa lo scorrimento, percepito come avviso: inizia 15 mm prima della parete con ampiezza, in passi del motore,
$ "ticks"=cases(100 & "se " 8<d_z<15, 170 & "se " 5<d_z<8, 250 & "se " d_z<=5) quad (d_z " in mm"). $
I valori $d_z=8$ e $d_z=15$ mm non sono assegnati. La forza virtuale $F_"VF"$ compare nello schema ma la slide avverte che non è resa nell’implementazione attuale.

Il confronto (pp. 101–102) usa lo stesso robot e lo stesso Geomagic Touch nelle due modalità, cambiando solo il ritorno. Partecipano otto persone senza esperienza (tre uomini, cinque donne) e un chirurgo; il compito è distinguere regioni sicure e non sicure e localizzare il promontorio sacrale usando il solo ritorno. La tabella riporta le voci con il verso della slide: valori alti indicano richiesta *bassa*.
#table(columns:(1.8fr,1fr,1fr,.9fr,.9fr),[Voce],[Cinest. (N=8)],[Cutaneo (N=8)],[Chir. cin.],[Chir. cut.],
[SUS (0–100)],[86,2 ± 6,7],[92,2 ± 8,4],[87,5],[95,0],
[Richiesta mentale bassa],[68,1 ± 25,2],[77,9 ± 20,4],[60],[70],
[Richiesta fisica bassa],[92,0 ± 8,0],[97,5 ± 2,1],[80],[80],
[Pressione temporale bassa],[88,9 ± 12,2],[99,0 ± 0,0],[99],[99],
[Prestazione],[73,8 ± 16,0],[75,0 ± 14,1],[80],[90],
[Sforzo basso],[63,1 ± 21,7],[77,4 ± 16,5],[40],[50],
[Frustrazione bassa],[96,4 ± 3,2],[98,5 ± 1,4],[90],[95],
[Comodità indossabile (1–5)],[—],[4,6 ± 0,5],[—],[4])
La slide definisce le due modalità statisticamente indistinguibili, senza indicare il test; numericamente il ritorno cutaneo è uguale o superiore in tutte le voci. Con otto soggetti, assenza di differenza significativa non dimostra equivalenza, e un vantaggio numerico non dimostra superiorità. L’opinione del chirurgo è un solo dato.

== Perché una parete virtuale può generare energia?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 103–112; Colgate, Stanley e Brown, 1995; Adams e Hannaford, 1999")

In un ambiente di realtà virtuale il modello numerico prende il posto del lato remoto: è un caso particolare di teleoperazione. L’obiettivo è un contatto realistico senza rimbalzi e ronzii, che compaiono soprattutto rendendo oggetti rigidi. I rimedi immediati sono ridurre la rigidezza resa o impugnare più fermamente il dispositivo, cioè aumentare lo smorzamento che la mano aggiunge. La causa è l’implementazione digitale di un ambiente spesso non lineare: campionamento, quantizzazione e ritardi di calcolo e integrazione. La p. 106 presenta la quantizzazione come «ritardi dovuti agli schemi di integrazione»; sono fenomeni distinti, perché la quantizzazione riguarda la risoluzione in ampiezza.

La parete virtuale campionata con periodo $T$ ha rigidezza $K$ (N/m), smorzamento $B$ (N s/m) e velocità stimata con la differenza all’indietro:
$ H(z)=K+B (z-1)/(T z) , quad "dispositivo: " 1/(m s+b) , quad b>(K T)/2+abs(B) . $ <parete>
$m$ e $b$ sono massa e smorzamento *fisici* del dispositivo. Tutti i termini della disuguaglianza sono in N s/m. A $T$ fissato, $K<2(b-abs(B))\/T$: con $b=1$ N s/m, $T=1$ ms e $B=0$ il limite è 2000 N/m; con $B=0,5$ scende a 1000; con $T=10$ ms e $B=0$ a 200 N/m. Aumentare lo smorzamento *digitale* non sostituisce quello meccanico, perché compare in valore assoluto a destra.

*Derivazione del termine elastico (ricostruita).* Il dispositivo preme nella parete a velocità costante $v$ per $N$ campioni, con passo $Delta x=v T$, poi torna indietro allo stesso modo. La forza $K x_k$ è mantenuta per tutto l’intervallo. In andata il lavoro assorbito è $sum_(k=0)^(N-1) K k Delta x^2=K Delta x^2 N(N-1)\/2$; al ritorno quello restituito è $sum_(k=0)^(N-1) K(N-k)Delta x^2=K Delta x^2 N(N+1)\/2$. La differenza è energia generata:
$ E_"gen"=K N Delta x^2=K x_max Delta x . $
Lo smorzatore fisico dissipa nello stesso ciclo, di durata $2 N T$, $E_"diss"=b v^2 2 N T=2 b N Delta x^2\/T$. La condizione $E_"diss">=E_"gen"$ è $b>=K T\/2$. Con $K=1000$ N/m, $v=0,1$ m/s, $T=1$ ms e $x_max=5$ mm si generano 0,5 mJ per ciclo a fronte di 12,5 mJ di energia elastica massima, il 4%. La derivazione vale per questa traiettoria; non dimostra la condizione per ogni ingresso né il termine $abs(B)$.

La p. 112 sottolinea anche il limite di questo approccio: la passività come criterio di progetto è conservativa, e uno smorzamento fisso scelto per il caso peggiore degrada le prestazioni in tutte le altre condizioni. Il TDPC risponde proprio a questo, aggiungendo smorzamento solo quando il saldo lo richiede.

=== Requisiti temporali del rendering
La restituzione aptica (_haptic rendering_) è il calcolo delle forze di contatto con oggetti virtuali. La p. 114 richiama due esigenze distinte: l’informazione tattile ad alta frequenza utile al realismo del contatto arriva fino a circa 10 kHz; per la stabilità con superfici dure i parametri fisici delle interfacce portano a una frequenza di ciclo di almeno 1000 Hz, riducibile a qualche centinaio di hertz per superfici morbide. Un ciclo a 1 kHz rappresenta per campionamento componenti fino a 500 Hz: non riproduce da solo una banda di 10 kHz, che richiede per esempio transitori sovrapposti ad anello aperto.

== Dal sensore di giunto alla coppia: il ciclo aptico
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 113–127 e 139–141. Springer Handbook of Robotics, citato nelle slide")

Il ciclo si ripete a ogni periodo e tutta la sua durata entra in $T$ di @parete.
#ill("ciclo", 72%, [Sette fasi, dai sensori articolari (1) all’amplificatore (7). Fonte 09, p. 116.]) <fig-ciclo>
Nella @fig-ciclo il ramo superiore trasforma misure di giunto in posizione dello strumento, l’ambiente virtuale produce la forza, il ramo inferiore la riporta ai motori. I sensori misurano in spazio dei giunti posizione $theta$ (o $q$) e velocità; la cinematica diretta e lo Jacobiano le trasformano in cartesiane,
$ x=phi(theta) , quad dot(x)=J(theta)dot(theta) . $
L’operatore può reggere virtualmente uno strumento, di forma nota e posa decisa da lui, oppure essere ridotto a un punto: il punto di interazione aptica (_Haptic Interaction Point_, HIP), che ha solo contatto puntiforme con gli oggetti. La cinematica diretta va dagli angoli all’estremità; quella inversa fa il percorso opposto e non è necessaria nel ciclo.

La rilevazione di collisione decide se l’HIP è nella superficie di un oggetto, descritta da poligoni o spline; si preferiscono algoritmi a tempo costante, perché il tempo peggiore deve stare nel periodo. All’esterno la forza è nulla. All’interno si determina il punto di interazione intermedio (_Intermediate Haptic Interaction Point_, IHIP, detto anche _proxy_), che resta sulla superficie, e lo si collega all’HIP con una molla virtuale.
#ill("ihip", 62%, [L’IHIP non si può scegliere con la sola distanza: in $P_4$ il punto più vicino è sulla faccia laterale. Fonte 09, p. 126; Ho, Basdogan e Srinivasan, 1999.]) <fig-ihip>
Nella @fig-ihip la punta entra dall’alto in $P_1$ e scende verso il fianco. In $P_1$–$P_3$ la faccia più vicina è quella superiore e la forza punta correttamente in alto; in $P_4$ è più vicina quella laterale e una regola puramente geometrica ruoterebbe la forza di 90°, espellendo lateralmente uno strumento entrato da sopra. Serve un algoritmo che ricordi la storia del contatto e mantenga la forza uscente dalla superficie di ingresso.

L’approccio tratta gli oggetti cedevoli come rigidi collegati all’operatore da una molla, il che fissa la massima rigidezza rappresentabile (p. 128). La molla è il caso particolare di accoppiamento virtuale (_virtual coupling_), che può comprendere smorzamento:
$ f=k x+b_c dot(x) , quad x=x_"IHIP"-x_"HIP" . $ <coupling>
I parametri si regolano sperimentalmente per stabilità e prestazioni. $b_c$ è lo smorzamento dell’accoppiamento, da non confondere con $b$ del dispositivo.

== La parete virtuale, le geometrie complesse e il controllo condiviso
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 129–139")

Il blocco elementare è la parete monodimensionale in $x_W$, con lo spazio libero a $x>x_W$ e forza positiva verso di esso:
$ F=cases(0 & "se " x>x_W, K(x_W-x) & "se " x<=x_W) , quad K>0 . $ <unilaterale>
#ill("h-parete", 80%, [Posizione reale dell’avatar dentro la parete, posizione ideale sul bordo e forza di reazione. Fonte 09, p. 132; Salisbury et al., 2004.]) <fig-h-parete>
Per $K$ grande la superficie è percepita come un muro. La legge è continua al confine ma ha pendenza discontinua: è un vincolo unilaterale governato da una commutazione non lineare, e la commutazione stessa avviene con un ritardo fino a un periodo, altra sorgente di energia spuria. *Esempio:* con $K=1000$ N/m e penetrazione di 3 mm la forza è 3 N e l’energia accumulata 4,5 mJ.

Geometrie complesse si descrivono con maglie poligonali: ogni poligono è essenzialmente una parete. La superficie può deformarsi globalmente mentre l’interazione locale resta quella di una parete (pp. 134–135; Zilles e Salisbury, 1995). Il modello elastico si arricchisce con smorzamento normale o tangenziale, attrito di Coulomb o non lineare parallelo alla superficie, e vibrazioni ad anello aperto all’istante dell’urto per rendere la durezza (p. 136).

Sovrapposte alla teleoperazione, le pareti diventano vincoli virtuali (_virtual fixtures_): guide visive o aptiche programmabili che limitano il moto o lo indirizzano lungo un percorso, come un righello (p. 138; Abbott et al., 2007). Si distinguono di regione proibita, come @vf, e di guida. Sono una forma di controllo condiviso (_shared control_): l’operatore dà comandi grossolani con un dispositivo a ritorno cinestetico, anelli sensoriali locali al teleoperatore li rifiniscono autonomamente, e l’intelligenza risulta distribuita (p. 137). Con ritardo, l’energia che una guida genera va contabilizzata come visto per la riflessione di impedenza.

== Come si passa dalla forza alle coppie degli attuatori?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 140–141")

Sia $J in RR^(d times q)$ lo Jacobiano e $f in RR^d$ la forza da presentare allo HIP. La slide dà $tau=J^T f$. La derivazione è il principio dei lavori virtuali: la potenza all’estremità deve coincidere con quella ai giunti per ogni velocità articolare,
$ f^T dot(x)=f^T J dot(theta)=tau^T dot(theta) quad forall dot(theta) arrow.double tau=J^T f . $ <jt>
Non serve invertire $J$. Valgono quasi-staticità e assenza di attrito e peso, o la loro compensazione separata. L’amplificatore converte le coppie in correnti; per un motore in continua $i=tau\/(n k_t)$ con $k_t$ costante di coppia e $n$ riduzione (integrazione).

*Esempio costruito.* Braccio planare con $l_1=l_2=0,15$ m, $theta_1=0$, $theta_2=90°$. Allora
$ J=mat(-"0,15", -"0,15"; "0,15", 0) " m" , quad f=vec(3, 0) " N" arrow.double tau=J^T f=vec(-"0,45", -"0,45") " N m". $
In prossimità di una singolarità alcune forze richiedono coppie piccole ma i movimenti corrispondenti sono impossibili, mentre altre direzioni richiedono coppie che possono saturare i motori. Se l’interazione comprende momenti, come con uno strumento non puntiforme, si aggiungono le velocità angolari nel prodotto di potenza e le relative righe dello Jacobiano. La p. 141 ricorda infine che sensori, cinematica, collisione, IHIP, forza, coppie e attuazione sono gli ingredienti minimi; ambienti complessi e attriti richiedono metodi più elaborati.

== Laboratorio del 14 dicembre: TDPC e rendering su sistema reale
#fonte("Calendario_Lezioni.pdf · p. 3, voce 25. Schemi da 09, orig. 8–42 e 103–141")
*Obiettivo.* Il registro documenta quattro ore di implementazione del TDPC e prova sperimentale su un sistema robotico reale, con interfacce aptiche, ambienti virtuali, visita e dimostrazioni. Nella raccolta non ci sono codice, registrazioni o risultati di quella giornata: ciò che segue è una *ricostruzione proposta*, non il programma del docente, e nulla è stato eseguito su hardware.

*Strumenti e ingressi attesi.* Un’interfaccia aptica con sensori di posizione, un robot o un ambiente virtuale, un ciclo a periodo fisso. Ingressi per porta: velocità misurata e forza nominale. Uscite: forza corretta, $alpha$, saldo.

*Algoritmo per due porte.* A ogni periodo si leggono $v_2,v_3,f_2,f_3$; si calcola $W=W_"prev"+f_2 v_2+f_3 v_3$; si azzerano $alpha_1,alpha_2$; se $W<0$ si applica @singola o @doppia; si calcolano le forze di @serie, si saturano, si inviano; infine si aggiorna $W_"prev"$ con le forze effettivamente inviate.

```python
def tdpc(W_prev, f2, v2, f3, v3, eps=1e-6):
    P_L, P_R = f2*v2, f3*v3
    W = W_prev + P_L + P_R
    a1 = a2 = 0.0
    if W < 0:
        S = W_prev + P_R
        if P_L < 0 <= P_R and abs(v2) > eps:
            a1 = -W / v2**2
        elif P_R < 0 <= P_L and abs(v3) > eps:
            a2 = -W / v3**2
        elif P_L < 0 and P_R < 0:
            if S >= 0 and abs(v2) > eps:
                a1 = -W / v2**2
            elif S < 0:
                if abs(v2) > eps: a1 = -f2 / v2
                if abs(v3) > eps: a2 = -S / v3**2
    f1, f4 = f2 + a1*v2, f3 + a2*v3
    return f1, f4, W_prev + f1*v2 + f4*v3
```
La soglia `eps` è un’aggiunta difensiva. Il saldo restituito usa le forze calcolate: con saturazione va ricalcolato con quelle saturate. La funzione è stata eseguita solo sui quattro stati dell’esempio precedente.

*Risultati da osservare e interpretazione.* Registrare tempi, $v$, $f$ nominali e corrette, $alpha$ e saldo. Ci si attende, con PC spento e contatto rigido, saldo che scende sotto zero e oscillazioni crescenti o persistenti; con PC acceso, saldo non negativo e interventi brevi. L’articolo 09b mostra proprio contatti contro una parete rigida a circa 1 kHz con e senza PC.

*Errori e limiti.* Velocità ottenuta per differenza di posizioni quantizzate, jitter del periodo, attrito non modellato, saturazione, $alpha$ impulsivo a bassa velocità. Un saldo non negativo non garantisce buona fedeltà percettiva. Senza hardware non si possono verificare stabilità del sistema reale né sensazioni.

*Domande d’esame collegate.* Perché il PO usa le forze nominali al passo corrente e quelle corrette ai precedenti? Che cosa si registra per provare che il PC ha dissipato la quantità giusta?

== Preparazione all’esame orale
Le domande seguenti sono costruite per lo studio; non sono domande attestate del docente.

=== Che cosa saper esporre, ricostruire e disegnare
Saper definire la passività a una e più porte, spiegando il ruolo di $E(0)$ e del «per ogni ingresso». Saper ricostruire @po, la separazione fra storia corretta e potenze nominali (@storia, @corretto) e tutti i casi fino a @doppia, dimostrando che nessuna forza cambia verso. Saper scrivere @ritardo e spiegare perché il PO sincrono non è calcolabile. Saper ricavare @fyd, @jt e il termine $K T\/2$ di @parete. Disegnare: il teleoperatore a due porte, i due PC in serie, il canale ritardato, i due livelli con serbatoi, il ciclo aptico, l’HIP con l’IHIP e la parete unilaterale.

=== Errori concettuali frequenti
Credere che $f v<0$ implichi attività, quando può essere restituzione di energia accumulata. Dimenticare $Delta T$ nel passaggio da $W$ all’energia. Attivare il PC sulla porta che assorbe. Lasciare che il PC inverta la forza. Mettere un solo PC in un sistema a due porte. Confondere il PC in serie con un parallelo per via del disegno a blocchi. Ritenere che la sostituzione sensoriale mantenga la stessa trasparenza. Confondere lo smorzamento fisico $b$ con quello virtuale $B$. Scegliere l’IHIP come punto più vicino. Usare $J^(-1)$ al posto di $J^T$.

=== Domande introduttive e di comprensione
*Perché la passività è uno strumento utile per la stabilità di un teleoperatore?* La risposta parte dal bilancio: un sistema passivo non può far crescere l’energia senza apporti. Poiché ambiente e operatore si assumono passivi e la connessione di sistemi passivi è passiva, basta agire sul teleoperatore. Il vantaggio è che non serve un modello accurato di ambiente o persona. Il limite è la conservatività e il fatto che passività non significa trasparenza. _Approfondimento possibile:_ un sistema non passivo può essere stabile? Sì, la condizione è solo sufficiente.

*Come funzionano PO e PC?* Il PO somma la potenza scambiata; il PC interviene quando il saldo è negativo e aggiunge uno smorzamento variabile alla porta che eroga, in serie se la causalità è di impedenza. Il coefficiente è il minimo che riporta a zero il saldo. A differenza di uno smorzatore fisso, è spento quando non serve.

*Che differenza c’è fra retroazione cinestetica, sostituzione e rinforzo cutaneo?* La prima agisce sui giunti e chiude un anello meccanico; la seconda sposta tutta l’informazione sulla pelle, rinunciando alla forza ma eliminando quell’anello; la terza conserva la forza finché è passiva e porta sulla pelle solo la parte tagliata.

=== Domande matematiche e di confronto
*Ricostruisci il caso 4.* Si scrive il saldo, si osserva che l’equazione ha due incognite, si impone la non inversione, si satura la porta sinistra con $alpha_1=-f_2\/v_2$ e si valuta $S$. Si conclude verificando le due potenze corrette. _Approfondimento:_ come cambierebbe con priorità a destra? Basta scambiare i ruoli; la ripartizione modifica quale utente percepisce la riduzione di forza.

*Dimostra la scala $K T\/2$.* Si usa il ciclo a velocità costante: energia generata $K x_max Delta x$, dissipata $2 b N Delta x^2\/T$. Va detto che è un argomento su una traiettoria, mentre il teorema di Colgate vale per tutti gli ingressi.

*Confronta TDPC sincrono e TDPA con ritardo.* Il primo osserva un unico saldo con dati simultanei; il secondo divide i flussi per direzione e impone $E_"out"<=E_"in"^"ricevuta"$. Il secondo tollera ritardi variabili e perdite ma è più restrittivo, soprattutto per forze predette localmente.

=== Domande applicative, di approfondimento e trasversali
*Una parete virtuale vibra: che cosa fai?* Si controllano periodo effettivo e jitter, $K$, $B$, stima della velocità, presa dell’utente; si può ridurre $K$, accorciare $T$, aggiungere smorzamento fisico, usare l’accoppiamento virtuale o il TDPC. Ogni rimedio ha un costo: rigidezza percepita, calcolo, attrito in spazio libero.

*Progetta il ritorno tattile per trovare un nodulo.* Grandezze misurate (forza, affondamento), stima della rigidezza con soglia su $delta$, mappa verso $theta$ con @fyd entro i limiti del dispositivo, banda dell’attuatore, validazione con provini a profondità note contro la palpazione diretta.

*Collegamento con la stima ai minimi quadrati:* come ricaveresti $m,q$ da coppie $(theta,sigma)$? Con una regressione lineare, controllando residui e intervallo di validità. *Con il controllo dei robot:* perché $J^T$ compare anche nel controllo di impedenza cartesiana? Per la stessa uguaglianza di potenze.

#ripasso

*Il PC deve intervenire ogni volta che una porta eroga potenza?* No: si guarda prima il saldo complessivo.

*Perché la priorità a sinistra può richiedere due PC?* Esaurita l’uscita sinistra non è lecito invertirla; il resto va dissipato a destra.

*Che cosa accomuna canale ritardato e parete campionata?* Lo scambio è calcolato con grandezze di istanti diversi.

*Perché la forza resa può differire da quella misurata?* Scalatura, vincoli e dissipazione modificano il comando.
