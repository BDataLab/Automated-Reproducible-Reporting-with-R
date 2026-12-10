# Lesson 5.6: Reports that do not break
**Video length:** about 13 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Make the report stop with a clear message when a parameter makes no sense
- Make `render_report()` return a row, `ok` or `FAILED`, instead of stopping the loop
- Write a list of what was made: `manifest.csv`

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. In lessons 5.1 and 5.2 render `reports/sitrep.qmd`; from lesson 5.3 run `scripts/05-render-reports.R`.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-check-the-parameters/` | `known_states`, `known_weeks` and `stop()` | `Unknown state 'Atlantis'. Choose one of: ...` |
| `step-02-keep-going/` | `tryCatch()` around `quarto_render()` | a FAILED row, and the loop goes on |
| `step-03-the-manifest/` | `write_csv(results, ...)` | `output/reports/manifest.csv` |

## The code you write
`````
# in the setup chunk of the report
known_states <- c("All", sort(unique(raw_data$state)))
if (!params$state %in% known_states)
  stop("Unknown state '", params$state, "'. Choose one of: ",
       paste(known_states, collapse = ", "), call. = FALSE)

# in render_report()
error <- tryCatch({
  quarto_render(...)
  file.rename(here("reports", file), file.path(out_dir, file))
  NA_character_
}, error = function(e) strsplit(conditionMessage(e), "\n")[[1]][1])
status <- if (is.na(error)) "ok" else "FAILED"
`````

## The ideas
| Idea | Meaning |
|---|---|
| fail early | Check the parameters before the slow work, and say what is wrong and what is allowed |
| `stop()` | Stops with a message. `call. = FALSE` keeps the message clean |
| `tryCatch()` | Run code; if it fails, run the `error` function instead of stopping |
| status column | `ok` or `FAILED`: the result of each job, kept as data |
| manifest | A CSV listing every report: state, week, file, status, seconds, error. The record of the run |
| fail loudly, finish the rest | One bad report must not stop the other six, and must not hide |

## What you should see
With `render_report("Atlantis")` you get a row with `status = FAILED` and the message `Unknown state 'Atlantis'...`, and the other reports are still made. After a full run, `output/reports/manifest.csv` has 7 rows, all `ok`.

## Common mistakes
| Problem | Fix |
|---|---|
| The error message is cryptic: `Error running quarto CLI from R` | That is Quarto's own wrapper. The helpful message is the one from your `stop()`: render the report by hand in the Terminal to read it |
| The loop still stops | The `tryCatch()` must wrap the whole render and the move, and return a row in both cases |
| A FAILED report leaves a half-made PDF | Check the status, not the file: a FAILED row has `file = NA` |
| `stop()` message is too long | Print the allowed values, not the whole data |
| `manifest.csv` is missing | `write_csv()` ran before the folder was made: `render_report()` creates `output/reports/` |

## Next
Lesson 5.7: one command.
