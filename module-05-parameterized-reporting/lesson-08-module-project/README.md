# Lesson 5.8: Module project: a report you can tune
**Practice:** 60 to 90 minutes · **No video** · **Check:** `project/check-project.R`

## What you do
Add a third parameter, `top_n`, so that the manager chooses how many LGAs the table shows. Pass it through `render_report()`, make the whole set of 7 reports with three LGAs each, check it, commit it and write a short reflection.

Open `project/PROJECT.md` for the brief, the steps, the hints and the marking guide. Try on your own first. The model answer is in `project/solution/`.

## Files
| File | What it is |
|---|---|
| `project/PROJECT.md` | The brief, steps, checklist, hints, marking guide, stretch ideas |
| `project/check-project.R` | Renders reports, runs your script and ticks 9 checks (about 2 minutes) |
| `project/solution/` | A complete working project: the lesson 5.7 files plus the additions |

## What you should see
The Borno report with `-P top_n:2` has two LGAs in its table (Maiduguri 117, Konduga 68). The script makes 7 reports with three LGAs each, and `manifest.csv` lists 7 reports, all ok.

## Common mistakes
| Problem | Fix |
|---|---|
| `top_n` has no effect | `slice_head(n = 5)` is still typed in the setup chunk: use `params$top_n` |
| `unused argument (top_n = 3)` | `render_report()` has no `top_n` argument yet |
| The parameter is not passed | It is missing from `execute_params = list(...)` in `render_report()` |
| The check takes long | It makes the reports: about 2 minutes |

## Next
Module 6: dashboards and deployment.
