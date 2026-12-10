# Lesson 6.8: Module project: a Signals page
**Practice:** 60 to 90 minutes · **No video** · **Check:** `project/check-project.R`

## What you do
The Director asks: "Where should I look first this week?" You add a **Signals** page to the dashboard: how many states have more cases than usual, and which ones. Then you build the whole site with one command and check it.

Open `project/PROJECT.md` for the brief, the steps, the hints and the marking guide. Try on your own first. The model answer is in `project/solution/`.

## Files
| File | What it is |
|---|---|
| `project/PROJECT.md` | The brief, steps, checklist, hints, marking guide, stretch ideas |
| `project/check-project.R` | Builds the site and ticks 9 checks (about 2 minutes) |
| `project/solution/` | A complete working project: the lesson 6.7 files plus the Signals page |

## What you should see
`docs/index.html` has three pages: Overview, Details, By state, and now Signals. The Signals page shows one value box (1 state with a signal in 2026-W46: Niger, 28 cases against 13) and a table. Built for 2026-W40 the page says what it finds for that week.

## Common mistakes
| Problem | Fix |
|---|---|
| The page is not called Signals | The heading must be `# Signals` (one `#`, at the start of the line) |
| `object 'signals' not found` | The value box chunk makes `signals`: put it before the table chunk |
| The table shows as code | The chunk needs `knitr::kable(format = "html")` as its last line |
| `could not find function "latest_week_signal"` | `R/epi_functions.R` from Module 3 is missing |
| The check takes long | It builds the 7 reports and the site: about 2 minutes |

## Next
Module 7: automation with GitHub Actions. The command `Rscript scripts/06-build-site.R` and its exit status are what a computer will run for you every Monday.
