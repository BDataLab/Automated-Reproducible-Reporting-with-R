// typst-template.typ
// The page layout of the report. Quarto fills in the values from the YAML header.

#let brand  = rgb("#034E54")
#let accent = rgb("#FA7D6B")
#let soft   = rgb("#E6F0F0")

#let sitrep(
  title: "Situation report",
  subtitle: "",
  org: "",
  period: "",
  prepared-by: "",
  doc,
) = {

  set page(paper: "a4", margin: (x: 2cm, top: 2.2cm, bottom: 2cm))
  set text(font: ("Calibri", "Arial", "Liberation Sans"), size: 10pt)
  set par(justify: false, leading: 0.65em)

  set page(
    header: context {
      if counter(page).get().first() > 1 [
        #set text(8pt, fill: luma(110))
        #org · #title #h(1fr) #period
        #line(length: 100%, stroke: 0.4pt + luma(200))
      ]
    },
    footer: context [
      #set text(8pt, fill: luma(110))
      #line(length: 100%, stroke: 0.4pt + luma(200))
      #prepared-by #h(1fr) Page #counter(page).display() of #counter(page).final().first()
    ],
  )

  block(width: 100%, fill: brand, inset: 16pt, radius: 3pt)[
    #set text(fill: white)
    #grid(columns: (1fr, auto), align: (left, right + horizon),
      [
        #text(8.5pt, tracking: 1pt)[#upper(org)]
        #v(2pt)
        #text(21pt, weight: "bold")[#title]
        #v(2pt)
        #text(11pt)[#subtitle]
        #v(1pt)
        #text(9pt)[Reporting period: #period]
      ],
      box(fill: white, inset: 5pt, radius: 3pt, image("logo.png", height: 1.4cm)),
    )
  ]
  v(0.8em)

  show heading.where(level: 1): it => {
    v(0.9em)
    block(width: 100%, below: 0.6em)[
      #text(13pt, weight: "bold", fill: brand)[#it.body]
      #v(-0.45em)
      #line(length: 100%, stroke: 1.2pt + brand)
    ]
  }
  show figure.caption: set text(8pt, fill: luma(90))

  set table(
    stroke: (x, y) => if y == 0 { (bottom: 1pt + brand) } else { (bottom: 0.4pt + luma(220)) },
    fill: (x, y) => if y == 0 { soft } else { none },
    inset: (x: 6pt, y: 4.5pt),
  )
  show table.cell.where(y: 0): set text(weight: "bold", size: 8.5pt)

  doc
}

// A KPI box:  #kpi("847", "Total cases")
#let kpi(value, label, color: brand) = block(
  width: 100%, inset: 9pt, radius: 3pt, stroke: 0.6pt + luma(210), fill: white,
)[
  #text(20pt, weight: "bold", fill: color)[#value] \
  #text(8pt, fill: luma(100))[#label]
]
