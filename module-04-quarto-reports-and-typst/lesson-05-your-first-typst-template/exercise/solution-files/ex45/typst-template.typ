// typst-template.typ: a small report layout (Exercise 4.5)

// the brand colour: purple
#let brand = rgb("#6A1B9A")

#let sitrep(
  title: "Situation report",
  org: "",
  period: "",
  prepared-by: "",
  doc,
) = {
  set page(
    paper: "a4",
    margin: (x: 2cm, top: 2.2cm, bottom: 2cm),
    footer: context [
      #set text(8pt, fill: luma(110))
      #prepared-by · DRAFT #h(1fr) Page #counter(page).display()
    ],
  )
  set text(font: ("Calibri", "Arial", "Liberation Sans"), size: 10pt)
  show heading.where(level: 1): it => text(13pt, weight: "bold", fill: brand)[#it.body]
  text(20pt, weight: "bold", fill: brand)[#title]
  v(1em)
  doc
}
