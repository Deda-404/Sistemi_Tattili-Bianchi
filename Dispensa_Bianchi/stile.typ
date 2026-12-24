#let blu = rgb("15344c")
#let verde = rgb("006d69")
#let chiaro = rgb("ebf4f3")
#let impagina(body) = {
  set document(title: "Sistemi tattili per la robotica e l’interazione uomo-macchina", author: "Appunti di studio · 1243I")
  set page(paper: "a4", margin: (x: 23mm, top: 24mm, bottom: 23mm),
    header: context if counter(page).get().first() > 1 {
      set text(font: "Libertinus Serif", size: 9pt, fill: verde)
      [SISTEMI TATTILI   #h(4pt) / #h(4pt)  ROBOTICA #h(1fr) 1243I  ·  2026/27]
      line(length: 100%, stroke: .55pt + verde)
    },
    footer: context if counter(page).get().first() > 1 {
      set text(size: 9pt, fill: blu)
      [Università di Pisa  #h(1fr) #counter(page).display("1")]
    })
  set text(lang: "it", font: "Libertinus Serif", size: 11pt, fill: rgb("1b2c37"))
  set par(justify: true, leading: .64em, spacing: .8em)
  set heading(numbering: "1.1", supplement: [capitolo])
  show heading: set text(fill: blu)
  show heading.where(level: 1): set text(size: 22pt)
  show heading.where(level: 2): set text(size: 15pt, fill: verde)
  show heading.where(level: 3): set text(size: 12pt)
  show raw: set text(size: 9pt)
  show raw.where(block: true): set text(size: 8pt)

  set math.equation(numbering: "(1)", supplement: [eq.])
  show math.equation.where(block: true): set text(size: 10.6pt)
  set table(stroke: (y: .4pt + rgb("bbcecf")), inset: 5pt, fill: (_,y) => if y == 0 {chiaro})
  show table: set text(size: 10pt)
  show figure.caption: set text(size: 9pt, fill: blu)
  show figure.caption: set par(justify: false)
  body
}
#let fonte(s) = block(above: -.4em, below: .7em, sticky: true)[#set par(justify:false, leading:.35em)
  #text(size:8.5pt,fill:rgb("466478"),s)]
#let nota(t,body) = block(width:100%,fill:chiaro,stroke:(left:2pt+verde),inset:9pt,breakable:false)[#text(fill:verde,weight:"bold",t) #h(4pt) #body]
#let ill(id,w,cap) = figure(image("figure/"+id+".png",width:w),caption:cap)
#let ripasso = heading(level:3,numbering:none,outlined:false)[Esercizi proposti per il ripasso]
#let voce(id,t) = context {
  let loc = locate(id)
  block(above: .36em, below: .36em,link(loc,[#text(fill:verde)[#counter(math.equation).at(loc).first()] #h(6pt) #t #box(width: 1fr, repeat[. ]) #counter(page).at(loc).first()]))
}
