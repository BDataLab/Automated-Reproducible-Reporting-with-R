# Lesson 5.3: Render from R
**Video length:** about 12 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Install the `quarto` package and call `quarto_render()` from a script
- Pass a parameter with `execute_params`
- Choose the file name with `output_file` and move the PDF into `output/reports/`
- Put it all in a function, `render_report()`, in `R/render_helpers.R`

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. In lessons 5.1 and 5.2 render `reports/sitrep.qmd`; from lesson 5.3 run `scripts/05-render-reports.R`.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-quarto-render/` | `quarto_render()` with `execute_params` | `reports/sitrep_Borno.pdf` |
| `step-02-move-the-file/` | a file name with the week, and a move to `output/reports/` | `Saved output/reports/sitrep_2026-W46_Borno.pdf` |
| `step-03-a-function/` | `report_name()` and `render_report()` in `R/render_helpers.R` | the script is four lines |

## The code you write
`````
library(here)
library(quarto)

render_report <- function(state, week_to = "2026-W46", out_dir = here("output", "reports")) {
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  file <- paste0("sitrep_", week_to, "_", state, ".pdf")
  quarto_render(
    input          = here("reports", "sitrep.qmd"),
    execute_params = list(state = state),
    output_file    = file,
    quiet          = TRUE
  )
  file.rename(here("reports", file), file.path(out_dir, file))
  file.path(out_dir, file)
}
`````

## The ideas
| Idea | Meaning |
|---|---|
| `quarto` package | Lets R run Quarto: `install.packages("quarto")`, once |
| `quarto_render()` | Renders a file from R. The same as pressing Render, but you can call it in a loop |
| `execute_params` | A list of parameters: `list(state = "Borno")`. The same as `-P state:Borno` |
| `output_file` | The name of the PDF. It must be a name only, not a path. The PDF is saved next to the `.qmd` |
| `file.rename()` | Moves the PDF to `output/reports/`, so the `reports/` folder only holds sources |
| a function | Anything you do more than once becomes a function with a clear name |
| file name pattern | `sitrep_<week>_<area>.pdf` sorts by week and says what it is without opening it |

## What you should see
`output/reports/sitrep_2026-W46_Borno.pdf`: the five-page Borno report. The `reports/` folder has no stray PDFs except the one you make with the Render button.

## Common mistakes
| Problem | Fix |
|---|---|
| `there is no package called 'quarto'` | Run `install.packages("quarto")` once |
| `output_file` has a path in it | Give only a file name. Move the file afterwards with `file.rename()` |
| `Error running quarto CLI from R` | The report itself failed. Render it by hand from the Terminal to read the real error: `quarto render reports/sitrep.qmd -P state:Borno` |
| The PDF is in `reports/`, not in `output/reports/` | `file.rename()` was not run, or the names do not match |
| `file.rename()` gives FALSE | The source file is not where you think. Check the name with `list.files(here("reports"))` |

## Next
Lesson 5.4: one report per state, with a loop.
