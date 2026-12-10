# Lesson 3.7: Key messages and report tables
**Video length:** about 11 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Write **key messages** that build themselves from the numbers with `sprintf()`
- Save every table as a CSV in `output/tables/`
- Save the messages to `output/key_messages.txt`
- See the whole analysis run in one go: 6 figures, 5 tables, 5 messages

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-key-messages/` | `key_messages()` | 5 sentences printed |
| `step-02-save-tables/` | five tables saved | `Saved 5 tables to output/tables/` |
| `step-03-save-messages/` | messages saved; final summary | `Analysis done: 6 figures, 5 tables, 5 key messages` |

## The code you write
```r
sprintf("%s reported the most cases: %d of %d (%.1f%%).",
        top$state, top$n, nrow(df), top$n / nrow(df) * 100)
```
```r
messages <- key_messages(linelist, population)
writeLines(messages, here("output", "key_messages.txt"))
```
The five sentences (from the real data):
- 847 cases were reported in 12 weeks (2026-W35 to 2026-W46).
- Borno reported the most cases: 276 of 847 (32.6%).
- Borno had the highest incidence: 6.6 cases per 100,000 people.
- Overall, 31 cases died (CFR 3.7%, 95% CI 2.5 to 5.2).
- The peak week was 2026-W42, with 102 cases.

## The ideas
| Idea | Meaning |
|---|---|
| `sprintf()` | Fill a text template: `%s` text, `%d` whole number, `%.1f` one decimal, `%%` a percent sign |
| `writeLines()` | Write text lines to the console or a file |
| `write_csv()` | Save a table; Module 4 will read these files |
| a number that writes its own sentence | When the data change, the text changes: no copying numbers by hand |
| reproducible | The same script on new data gives a new, consistent set of numbers, tables and figures |

## Why this lesson matters
In Module 4 you will build a report in Quarto and Typst. The numbers in its text should never be typed by hand: one typo and the report is wrong, and every week you must retype them. Sentences that build themselves from the data are the bridge between analysis and report.

## Common mistakes
| Problem | Fix |
|---|---|
| `%d` gives an error with a decimal number | Use `%d` only for whole numbers (integers). For decimals use `%.1f` |
| A percent sign disappears | Write `%%` in `sprintf()` to print one `%` |
| `output/tables` not found | `dir.create(here("output", "tables"), recursive = TRUE, showWarnings = FALSE)` |
| The sentence has the wrong state | Check the sorting: `count(df, state, sort = TRUE)[1, ]` takes the state with the most cases |

## Next
Lesson 3.8: the module project.
