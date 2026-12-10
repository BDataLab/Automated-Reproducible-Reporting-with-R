# Exercise 4.5: change a Typst template
**Time:** 25 minutes · **Files:** `starter.qmd`, the folder `files/ex45/`, `check.R`

## What to do
1. Copy `starter.qmd` to `reports/exercise.qmd`, the folder `files/ex45` to `reports/ex45`, and `check.R` to `scripts/check-exercise.R`.
2. Open `reports/ex45/typst-template.typ` and do the two TODOs:
   - change the brand colour to purple, `#6A1B9A`
   - add the word `DRAFT` to the footer, before the page number
3. Press **Render**, look at the PDF, then run `check-exercise.R`.

## What you should see
```
  ✔ the report renders to a PDF without errors
  ✔ the brand colour is purple (#6A1B9A)
  ✔ the old teal colour (#034E54) is gone
  ✔ the footer contains the word DRAFT
  ✔ the heading still works (Summary)

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

A colour in Typst is written `rgb("#RRGGBB")`. The colour is defined once, at the top, as `brand`, and used everywhere else.
</details>

<details><summary>Hint 2</summary>

The footer is the `footer: context [ ... ]` part. Inside it, text is just written after `#prepared-by`. Add ` · DRAFT` there.
</details>

<details><summary>Hint 3: the full solution</summary>

```typst
#let brand = rgb("#6A1B9A")
...
footer: context [
  #set text(8pt, fill: luma(110))
  #prepared-by · DRAFT #h(1fr) Page #counter(page).display()
],
```
</details>

## Stretch (optional)
Change the font to another one on your computer. What happens if the font is missing? (Typst prints a warning and uses the next one in the list.)
