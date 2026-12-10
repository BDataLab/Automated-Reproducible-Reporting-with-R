# Lesson 7.2: R and Quarto on the machine
**Video length:** about 13 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Set up R and Quarto with ready-made actions
- Install the R packages the project needs
- Run `scripts/06-build-site.R` on the machine
- Read the log of a run

## Step files (`code/`)
Each step folder holds the files of your project at that point (`.github/workflows/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 7.1, your project needs the files from Modules 3, 5 and 6 (the Module 6 end files: `module-06-dashboards-and-deployment/lesson-07-keep-it-up-to-date/code/end/`). The `.github` folder starts with a dot: it may be hidden in your file explorer.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-setup-r/` | `r-lib/actions/setup-r` | R is installed on the machine |
| `step-02-setup-quarto/` | `quarto-dev/quarto-actions/setup` | Quarto is installed (and its built-in Typst) |
| `step-03-packages/` | `r-lib/actions/setup-r-dependencies` with a list of packages | the packages are installed (and cached) |
| `step-04-build/` | the hello step becomes `Rscript scripts/06-build-site.R` | the site is built on GitHub |

## The code you write
`````
steps:
  - name: Get the project files
    uses: actions/checkout@v7

  - name: Set up R
    uses: r-lib/actions/setup-r@v2
    with:
      use-public-rspm: true

  - name: Set up Quarto
    uses: quarto-dev/quarto-actions/setup@v2

  - name: Install the R packages
    uses: r-lib/actions/setup-r-dependencies@v2
    with:
      cache-version: 1
      packages: |
        any::here
        any::readr
        any::quarto
        # ... the full list is in the step folder

  - name: Build the site
    run: Rscript scripts/06-build-site.R
`````

## The ideas
| Idea | Meaning |
|---|---|
| clean machine | Nothing is installed: no R, no Quarto, no packages. Every run starts again from nothing |
| `setup-r` | Installs R. `use-public-rspm: true` downloads packages as ready-made binaries: much faster |
| `quarto-actions/setup` | Installs Quarto. Typst is built into Quarto: no other install is needed for the PDFs |
| `setup-r-dependencies` | Installs R packages. `packages:` is the list, one `any::name` per line |
| cache | GitHub keeps the installed packages for the next run. The first run takes minutes, later ones are faster. `cache-version` lets you start again from nothing |
| order | Checkout, R, Quarto, packages, then the build: each step needs the ones before |
| the log | Every step has a log you can open. When a run fails, the red step is the first place to look |
| fonts | The report template asks for Calibri, Arial or Liberation Sans. On Ubuntu it uses the last one: the PDFs look a little different from yours |

## What you should see
The run *Build site* shows five steps. The step `Build the site` prints the same lines as on your computer: `Rendered 7 reports for ...`, `Building the website`, and `Site for 2026-W46 built in ... s: 7 reports, 0 broken links`. The first run takes several minutes (it installs the packages); the next ones are faster.

## Common mistakes
| Problem | Fix |
|---|---|
| `there is no package called ...` | The package is missing from the `packages:` list. Add it, as `any::name` |
| `quarto: command not found` | The Quarto step is missing or comes after the build step |
| The first run is slow | It is installing packages. The cache makes the next runs faster |
| `cannot open file 'data/clean/linelist_clean.csv'` | The data is not in the repository. Commit `data/clean/` (this is simulated data: for real data see lesson 7.6) |
| The PDFs have another font | Ubuntu has no Calibri: the template falls back to Liberation Sans. Expected |

## Next
Lesson 7.3: run it every Monday, and choose the week.
