# Lesson 6.5: One website
**Video length:** about 11 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Make `site/` a Quarto website project with `_quarto.yml`
- Save the pages in a `docs/` folder
- Add a navbar and a footer
- Build the whole site with one command: `quarto render site`

## Step files (`code/`)
Each step folder holds the files of your project at that point (`site/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 6.1, copy the Module 5 end files into your project (`module-05-parameterized-reporting/lesson-07-one-command/code/end/`), and `R/epi_functions.R` from Module 3.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-the-project-file/` | `site/_quarto.yml` with `type: website` and `output-dir: ../docs` | `docs/index.html` and `docs/reports.html` |
| `step-02-the-navbar/` | a title and a navbar with Dashboard and Reports | a menu on the reports page |
| `step-03-a-footer/` | `page-footer` with the SIMULATED DATA line | a footer on every page |

## The code you write
`````
# site/_quarto.yml
project:
  type: website
  output-dir: ../docs

website:
  title: "Outbreak dashboard"
  page-footer: "SIMULATED DATA for training. Made with R and Quarto · Business Data Laboratory"
  navbar:
    left:
      - href: index.qmd
        text: Dashboard
      - href: reports.qmd
        text: Reports

format:
  html:
    theme: cosmo
`````

## The ideas
| Idea | Meaning |
|---|---|
| `_quarto.yml` | A file in a folder that makes the folder a Quarto project: the settings are shared by every page |
| `type: website` | Quarto renders every `.qmd` in the folder and links them together |
| `output-dir: ../docs` | Where the finished pages go: the folder `docs/`, one level up from `site/` |
| `docs/` | The finished site: HTML, charts, styles and the PDFs. It is the only folder that goes on the web |
| navbar | The menu at the top of the ordinary pages. The dashboard has its own top bar and uses the `nav-buttons` of lesson 6.4 |
| `page-footer` | A line at the bottom of every ordinary page. Use it to say the data is simulated |
| `quarto render site` | One command builds all the pages |

## What you should see
After `quarto render site`: a folder `docs/` with `index.html` (the dashboard), `reports.html` (with the navbar and footer), `reports/` (the seven PDFs) and the folder `site_libs/`. Open `docs/index.html` in a browser: the whole site works without a server.

## Common mistakes
| Problem | Fix |
|---|---|
| `docs/` is empty or missing | `output-dir` is written from the folder of `_quarto.yml`: `../docs` goes one level up, to your project |
| The PDFs are not in `docs/reports/` | They were not in `site/reports/` when you rendered. Run `copy_reports()` first |
| The dashboard has no navbar | That is expected: a dashboard has its own bar. Use `nav-buttons` to link to other pages |
| `quarto render site` renders the Module 5 report too | It does not: only the `.qmd` files inside `site/`. The report stays in `reports/` |
| An error about `_quarto.yml` | Check the indentation: YAML uses spaces, not tabs, and every level is two spaces |

## Next
Lesson 6.6: put it on the web.
