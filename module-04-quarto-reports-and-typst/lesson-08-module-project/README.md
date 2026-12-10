# Lesson 4.8: Module project: make the report yours
**Practice:** 60 to 90 minutes · **No video** · **Check:** `project/check-project.R`

## What you do
Take the report you built in lessons 4.1 to 4.7 and make it yours: your organisation, a new table of the **top 5 LGAs** with a reference and an inline sentence, and a fifth KPI box. Then check it, commit it and write a short reflection.

Open `project/PROJECT.md` for the brief, the steps, the hints and the marking guide. Try on your own first. The model answer is in `project/solution/`.

## Files
| File | What it is |
|---|---|
| `project/PROJECT.md` | The brief, steps, checklist, hints, marking guide, stretch ideas |
| `project/check-project.R` | Renders your report and ticks 10 checks |
| `project/solution/` | A complete working project: the lesson 4.7 report plus the additions |

## What you should see
The report grows from 4 to 5 KPI boxes, gets a table `tbl-lga` (Maiduguri, Borno, 117 cases, 13.8% at the top), and still has its 5 pages and the simulated-data notice.

## Common mistakes
| Problem | Fix |
|---|---|
| The check says `not yet` for `tbl-lga` | The chunk label must be exactly `tbl-lga`, with a `tbl-cap` |
| `117` fails the "not typed by hand" check | Use inline code: `` `r top_lgas$cases[1]` `` |
| The fifth box does not show | Add the value and the label to both vectors in `kpi_row()` |
| A heading is alone at the foot of a page | Add `{{< pagebreak >}}` before it |

## Next
Module 5: automating the report (one command, many reports).
