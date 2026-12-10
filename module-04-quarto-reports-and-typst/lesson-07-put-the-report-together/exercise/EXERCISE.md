# Exercise 4.7: a page break and a callout
**Time:** 20 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
Add to the end of the report:
1. a **page break**
2. a heading `# Reading guide`
3. a **tip callout** with the title `How to read the rates` and one sentence inside it

## How to run it
Copy `starter.qmd` to `reports/exercise.qmd` and `check.R` to `scripts/check-exercise.R`. Your project needs the files in `code/end/` of this lesson and `reports/logo.png`.

## What you should see
```
  ✔ the report renders to a PDF without errors
  ✔ there is a page break
  ✔ there is a section called Reading guide
  ✔ there is a callout with the title 'How to read the rates'
  ✔ the callout is a tip (callout-tip in the .qmd file)

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

A page break is written `{{< pagebreak >}}` on its own line. Look at how the appendix starts in `code/end/reports/sitrep.qmd`.
</details>

<details><summary>Hint 2</summary>

A callout is a fenced div: `::: {.callout-tip title="..."}`, the text, and a line with `:::`.
</details>

<details><summary>Hint 3: the full solution</summary>

````
{{< pagebreak >}}

# Reading guide

::: {.callout-tip title="How to read the rates"}
A rate per 100,000 people lets you compare states of different sizes.
:::
````
</details>

## Stretch (optional)
Try `callout-warning` and `callout-important`. How do the colours differ?
