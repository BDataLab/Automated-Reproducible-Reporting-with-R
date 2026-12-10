# Exercise 6.5: A small website
**Time:** 20 minutes · **Files:** `starter.yml`, `check.R`

## What to do
The folder `files/` holds a tiny site: `index.qmd`, `about.qmd` and a `_quarto.yml` that is not finished. Make it a **website project** that saves its pages in `../exercise-docs`, with a **navbar** that has two links: Home and About.

## How to run it
Copy the whole `files/` folder to your project folder and call the copy `exercise-site`. Copy `starter.yml` to `exercise-site/_quarto.yml` and edit it (it has the TODOs). Copy `check.R` to `scripts/check-exercise.R`. Run `quarto render exercise-site` in the Terminal, look at `exercise-docs/index.html`, then run `check-exercise.R`.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and the files from the earlier modules: `R/epi_functions.R` from Module 3, and the Module 5 end files).

## What you should see
```
The pages `index.html` and `about.html` in `exercise-docs/`, both with a navbar: Home and About.
The check ticks all six items.
```

## Hints
<details><summary>Hint 1</summary>

A website project needs `project:` with `type: website`. The output folder is `output-dir:`, written relative to the folder of `_quarto.yml`.
</details>

<details><summary>Hint 2</summary>

The navbar is `website:` then `navbar:` then `left:`, and a list of items with `href:` (the file) and `text:` (the words on the button).
</details>

<details><summary>Hint 3: the full solution</summary>

````
project:
  type: website
  output-dir: ../exercise-docs

website:
  title: "Exercise site"
  navbar:
    left:
      - href: index.qmd
        text: Home
      - href: about.qmd
        text: About
````
The full file is in `solution.yml`.
</details>

## Stretch (optional)
Add `right:` with a link to your own web page, or to <https://quarto.org>.
