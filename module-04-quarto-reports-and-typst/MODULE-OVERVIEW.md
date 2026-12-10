# Module 4: Quarto reports and Typst templates

**Time:** about 8 to 10 hours · **Lessons:** 8 (7 with video, 1 project) · **You finish with:** a branded 5-page PDF situation report, made by one text file, that rebuilds itself from the data.

## The question this module answers
"How do I stop copying numbers into Word every week?" You write the report as code. Quarto runs the R code, puts the numbers, tables and figures into the text, and Typst makes the PDF with your own layout.

## What you build
The **Weekly Situation Report**, from the analysis in Module 3:
- page 1: banner with logo, four KPI boxes, key messages, the epi curve
- page 2: cases by state, incidence and case fatality rate
- page 3: severity and people (age and sex)
- page 4: trend and the signal table
- page 5: the simulated-data warning and the method

## Lessons
| # | Lesson | Practice | You learn |
|---|---|---|---|
| 4.1 | Your first Quarto report | 25 min | `.qmd`, YAML, chunks, Render, `echo: false` |
| 4.2 | Numbers in the text | 25 min | inline code, `results: asis`, rounding |
| 4.3 | Figures that explain | 25 min | `fig-` labels, captions, alt text, `@fig-` references |
| 4.4 | Tables that read well | 25 min | `kable()`, column names, `tbl-` labels, combined table |
| 4.5 | Your first Typst template | 25 min | template partials, header, footer, page X of Y, styles |
| 4.6 | Brand the report | 25 min | banner, logo, KPI boxes, raw Typst, callouts |
| 4.7 | Put the report together | 20 min | page breaks, alert text, appendix |
| 4.8 | Module project | 60 to 90 min | your organisation, top 5 LGAs table, fifth KPI box |

## What you need
- R 4.2 or later, RStudio, the course project from Modules 1 to 3
- **Quarto 1.4 or later** (installed with recent RStudio; check with `quarto --version`). Typst comes with Quarto: nothing else to install
- `R/epi_functions.R` from Module 3 (copy from `module-03-epi-analysis/lesson-07-key-messages-and-report-tables/code/end/R/` if you skipped Module 3)
- `assets/logo.png` from this module, copied to `reports/logo.png`

## How each lesson works
1. Watch the video and follow along. The `code/` folder has a snapshot after every step: copy one if you get lost.
2. Do the exercise (`exercise/EXERCISE.md`): copy `starter.qmd` to `reports/exercise.qmd`, fill in the TODOs, and run `check.R`.
3. Take the 5-question quiz.

## Files in this module
| File | Use |
|---|---|
| `GLOSSARY.md` | Every new word, in plain language |
| `CHEATSHEET.md` | One page of syntax to keep open |
| `TROUBLESHOOTING.md` | Errors you will meet, and the fix |
| `assets/logo.png` | The logo for the banner |
| `lesson-0X-*/code/` | `start/`, step folders and `end/` for each lesson |

## Honest limits
- Typst 0.11 (inside Quarto 1.6) cannot keep a heading with the paragraph after it. Lesson 4.7 solves this with page breaks.
- Fonts: the template asks for Calibri, then Arial, then Liberation Sans. On a machine without any of them Typst picks another font and prints a warning.
- The data are **simulated**. Do not use these numbers as real surveillance data.

## Next
Module 5: one command, many reports (parameters and automation).
