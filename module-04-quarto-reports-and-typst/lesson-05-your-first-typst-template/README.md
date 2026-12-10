# Lesson 4.5: Your first Typst template
**Video length:** about 14 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Understand the two template files: `typst-template.typ` and `typst-show.typ`
- Pass `title`, `org`, `period` from the YAML header to the template
- Add a header and a footer with "Page X of Y"
- Style the headings, the figure captions and the tables

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. Render `reports/sitrep.qmd` to see the result.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-template-files/` | the two files and `template-partials:` in the YAML | a PDF with the template's page size and font |
| `step-02-header-and-footer/` | header and footer | "Page 2 of 5" at the bottom |
| `step-03-headings-and-captions/` | heading rule and caption style | teal headings with a line |
| `step-04-table-style/` | table borders and header fill | a table with a light header row |

## The code you write
`````
// typst-template.typ
#let brand = rgb("#034E54")

#let sitrep(title: "", org: "", period: "", doc) = {
  set page(paper: "a4", margin: (x: 2cm, top: 2.2cm, bottom: 2cm))
  set text(font: ("Calibri", "Arial", "Liberation Sans"), size: 10pt)
  show heading.where(level: 1): it => text(13pt, weight: "bold", fill: brand)[#it.body]
  doc
}

// typst-show.typ
#show: doc => sitrep(
$if(title)$  title: "$title$",$endif$
  doc,
)
`````

## The ideas
| Idea | Meaning |
|---|---|
| Typst | A modern typesetting language. Quarto uses it to make PDFs, with no LaTeX to install |
| template partial | A file that replaces a piece of Quarto's own template. Listed under `template-partials:` |
| `typst-template.typ` | Defines the page layout as a function, `sitrep(...)` |
| `typst-show.typ` | Calls that function and hands over the YAML values with `$title$` |
| `set` and `show` rules | `set page(...)` changes a default; `show heading...` restyles one element |
| `context` | Lets the footer read the page counter: "Page 2 of 5" |

## What the report shows
The same report content, now in your layout: a header on pages after the first, a footer with the page number, teal headings with a rule under them, and tables with a light header row.

## Common mistakes
| Problem | Fix |
|---|---|
| Error `unexpected argument` in the .typ file | Typst 0.11 (inside Quarto 1.6) does not know newer arguments. Remove it or use a simpler form |
| Page 1 is blank | A `set page(...)` written after content forces a new page. Put every `set page` before the content |
| The footer does not show | Check `footer: context [ ... ]` is inside `set page(...)` |
| `$title$` appears literally | `typst-show.typ` is missing from `template-partials:`, or the YAML key has a different name |
| Changes do not appear | Check you saved the .typ file and rendered the right .qmd |

## Next
Lesson 4.6: brand the report with a banner, a logo, KPI boxes and callouts.
