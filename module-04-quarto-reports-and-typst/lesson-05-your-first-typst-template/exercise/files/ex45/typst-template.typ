// typst-template.typ: a small report layout (Exercise 4.5)

// TODO 1: change the brand colour to purple: #6A1B9A
#let brand = rgb("#034E54")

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
    // TODO 2: add the word DRAFT to the footer, before the page number
    footer: context [
      #set text(8pt, fill: luma(110))
      #prepared-by #h(1fr) Page #counter(page).display()
    ],
  )
  set text(font: ("Calibri", "Arial", "Liberation Sans"), size: 10pt)
  show heading.where(level: 1): it => text(13pt, weight: "bold", fill: brand)[#it.body]
  text(20pt, weight: "bold", fill: brand)[#title]
  v(1em)
  doc
}
