# Lesson 2.5: Checks that stop the pipeline
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Why a pipeline must be able to **refuse** to continue
- Write `validate_linelist(df)`: it collects **all** problems, then stops once with a clear message
- Add it to the pipeline
- **Test the guard** on a deliberately broken copy

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-validate-function/` | `validate_linelist()` | function only |
| `step-02-use-the-guard/` | `linelist <- validate_linelist(linelist)` | `All data checks passed` |
| `step-03-test-the-guard/` | breaks a copy on purpose and shows the message | `unknown state: Kanoo` and `sex is not Female, Male or NA` |

## The code you write
```r
validate_linelist <- function(df, max_age = 110) {
  unknown_states <- sort(unique(df$state[is.na(df$state) | !df$state %in% valid_states]))
  problems <- c(
    if (anyDuplicated(df$case_id) > 0) "case_id is not unique",
    if (length(unknown_states) > 0)
      paste0("unknown state: ", paste(unknown_states, collapse = ", ")),
    if (!all(df$sex %in% c("Female", "Male", NA))) "sex is not Female, Male or NA"
    # ... more checks ...
  )
  if (length(problems) > 0) {
    stop("Data checks failed:\n  - ", paste(problems, collapse = "\n  - "), call. = FALSE)
  }
  invisible(df)
}
```
```r
linelist <- validate_linelist(linelist)
```

## The ideas
| Idea | Meaning |
|---|---|
| `stop("message")` | Stop the script with an error |
| `if (condition) "text"` | Gives the text when TRUE and nothing (`NULL`) when FALSE, so `c()` keeps only real problems |
| collect, then stop | Show **all** problems at once, not just the first |
| `invisible(df)` | Return the data without printing it, so you can chain: `x <- validate_linelist(x)` |
| `try(..., silent = TRUE)` | Run code and keep going if it fails (used to test the guard) |
| `call. = FALSE` | Keep the error message short and clean |

## Why stop?
A report built on bad data looks fine and is wrong. An error you can see is better than a wrong number nobody notices. But: **a guard you never tested may not work.** That is why we break a copy on purpose.

## Common mistakes
| Problem | Fix |
|---|---|
| The guard never stops anything | You validated the right table? Test with a broken copy |
| Only the first problem is shown | You used `stop()` inside each check. Collect into `problems` first |
| Error message is hard to read | Start each line with `- ` and name the column and the bad value |
| The guard stops on good data | Your check is too strict. Print the value that triggers it |

## Next
Lesson 2.6: summaries and the answer key.
