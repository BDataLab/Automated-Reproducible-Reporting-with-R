# Lesson 6.4: A page for the reports
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Copy the PDFs from `output/reports/` into the site
- Read `manifest.csv` and print a table of links
- Write the page `site/reports.qmd`
- Add a button on the dashboard that goes to the page

## Step files (`code/`)
Each step folder holds the files of your project at that point (`site/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 6.1, copy the Module 5 end files into your project (`module-05-parameterized-reporting/lesson-07-one-command/code/end/`), and `R/epi_functions.R` from Module 3.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-copy-the-pdfs/` | `copy_reports()` in `R/site_helpers.R` | the PDFs are in `site/reports/` |
| `step-02-the-links-table/` | `reports_table()` and `site/reports.qmd` | a page with a table of 7 links |
| `step-03-a-button-on-the-dashboard/` | `nav-buttons` in the dashboard's YAML | a Reports button at the top of the dashboard |

## The code you write
`````
# R/site_helpers.R
copy_reports <- function(from = here("output", "reports"), to = here("site", "reports")) {
  dir.create(to, recursive = TRUE, showWarnings = FALSE)
  unlink(list.files(to, pattern = "[.]pdf$", full.names = TRUE))   # no old reports left behind
  pdfs <- list.files(from, pattern = "[.]pdf$", full.names = TRUE)
  file.copy(pdfs, to)
  length(pdfs)
}

reports_table <- function(manifest) {
  ok   <- manifest[manifest$status == "ok", ]
  rows <- sprintf("| %s | %s | [PDF](reports/%s) |", ok$state, ok$week_to, ok$file)
  c("| Area | Last week | Report |", "|:-----|:----------|:-------|", rows)
}
`````

## The ideas
| Idea | Meaning |
|---|---|
| the site folder is the web | A web page can only link to files that are inside the site. A PDF in `output/reports/` is outside: copy it into `site/reports/` |
| relative link | `reports/sitrep_2026-W46_Borno.pdf` means: the folder `reports` next to this page. It works on your computer and on the web |
| absolute link | `C:/Users/...`: it works only on your computer. Never use one in a page |
| `manifest.csv` | The list from Module 5. It is the source of the page: only the reports that worked are listed |
| `sprintf()` and `[text](link)` | Builds one Markdown row per report: `| Borno | 2026-W46 | [PDF](reports/...) |` |
| `nav-buttons` | A button at the top of the dashboard that goes to another page |

## What you should see
`site/reports.html`: a heading Reports, one sentence, and a table with 7 rows (All, Borno, Enugu, Kano, Lagos, Niger, Rivers), each with a link to its PDF. On the dashboard, a **Reports** button at the top right opens this page.

## Common mistakes
| Problem | Fix |
|---|---|
| The link opens a page that says `File not found` | The PDF is not in `site/reports/`. Run `copy_reports()` first |
| The table shows as plain text with `|` | The chunk needs `#| results: asis` |
| `cannot open file '../output/reports/manifest.csv'` | Run the Module 5 script first: it writes the manifest |
| An old report is still listed | `copy_reports()` deletes the old PDFs first. The list comes from the manifest, so run the reports script before the site |
| The button does nothing | `href` is the page that Quarto makes: `reports.html`, not `reports.qmd` |

## Next
Lesson 6.5: join the dashboard and the reports page into one website.
