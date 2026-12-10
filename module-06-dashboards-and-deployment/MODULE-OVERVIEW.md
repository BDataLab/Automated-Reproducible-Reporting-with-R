# Module 6: Dashboards and deployment

**Time:** about 8 to 10 hours · **Lessons:** 8 (7 with video, 1 project) · **You finish with:** a small website, with a dashboard and a page of reports, built by one command and ready to put on the web.

## The question this module answers
"How do I show the same numbers on a screen, and keep them up to date?" The Module 5 reports are for people who print. A **dashboard** is for people who look at a screen: a few numbers and one chart, in ten seconds. A **website** joins the dashboard and the reports. One command builds it.

## What you build
- `site/index.qmd`: a Quarto dashboard with value boxes, a chart, tabs, two pages, one tab per state, and a `week_to` parameter
- `site/reports.qmd`: a page with a link to each PDF, made from `manifest.csv`
- `site/_quarto.yml`: makes `site/` a website project that saves its pages in `docs/`
- `R/site_helpers.R`: `copy_reports()`, `reports_table()`, `write_nojekyll()`, `check_links()`
- `scripts/06-build-site.R`: `Rscript scripts/06-build-site.R 2026-W44` makes the reports, the dashboard, the reports page, checks every link, and prints `Site for 2026-W44 built in 51 s: 7 reports, 0 broken links`

## Lessons
| # | Lesson | Practice | You learn |
|---|---|---|---|
| 6.1 | Your first dashboard | 20 min | `format: dashboard`, rows, cards, value boxes |
| 6.2 | Layout: tabs and pages | 20 min | `{.tabset}`, `# Page`, `kable(format = "html")` |
| 6.3 | One tab per state | 25 min | a loop with `results: asis`, `params: week_to` |
| 6.4 | A page for the reports | 25 min | `copy_reports()`, a table of links, `nav-buttons` |
| 6.5 | One website | 20 min | `_quarto.yml`, `output-dir`, navbar, footer |
| 6.6 | Put it on the web | 25 min | static sites, GitHub Pages, Netlify Drop, `check_links()` |
| 6.7 | Keep it up to date | 20 min | one build script, the week argument, exit status |
| 6.8 | Module project | 60 to 90 min | a Signals page |

## What you need
- Everything from Module 5: the end files of lesson 5.7 (`reports/sitrep.qmd`, `R/render_helpers.R`, `scripts/05-render-reports.R`), and `R/epi_functions.R` from Module 3
- Quarto **1.4 or later** (dashboards were added in 1.4). The R packages `quarto`, `readr`, `dplyr`, `stringr`, `tibble`, `here`
- A browser. For lesson 6.6 you also need a GitHub account (free), or a Netlify account (free)

## How each lesson works
1. Watch the video and follow along. The `code/` folder has a snapshot after every step: copy one if you get lost.
2. Do the exercise (`exercise/EXERCISE.md`). Copy `starter.qmd` (or `starter.R`) and `check.R` as the exercise says, and run the check.
3. Take the 5-question quiz.

## Files in this module
| File | Use |
|---|---|
| `GLOSSARY.md` | Every new word, in plain language |
| `CHEATSHEET.md` | One page of syntax to keep open |
| `TROUBLESHOOTING.md` | Errors you will meet, and the fix |
| `lesson-0X-*/code/` | `start/`, step folders and `end/` for each lesson |

## Honest limits
- The dashboard is **static**: the charts are pictures made when you build. Nothing updates in the browser. To change what is shown, you rebuild the site. (Interactive dashboards need Shiny or a server: this course does not cover them.)
- **Publishing was not tested for you.** The lessons and the checks were run on your computer (Windows), and they prove that `docs/` is complete and that its links work. Putting the folder on GitHub Pages or Netlify depends on those services and on your account: the steps in lesson 6.6 are the standard ones, but follow the service's own page if a screen is different.
- `check_links()` checks links to **files**. It does not check links to other websites, or a link that points to a place inside a page.
- The data are **simulated**, and the site you publish in this module is a training site. Do not publish real case data on a public page.

## Next
Module 7: automation with GitHub Actions. The script and its exit status are what a computer will run for you every Monday.
