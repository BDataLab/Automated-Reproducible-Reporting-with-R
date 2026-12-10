# Lesson 4.3: Figures that explain
**Video length:** about 13 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Put a ggplot figure in the report from an R chunk
- Give it a **label** (`fig-`), a **caption** and **alt text**
- Set its size with `fig-width` and `fig-height`
- Refer to it in the text with `@fig-curve`

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. Render `reports/sitrep.qmd` to see the result.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-first-figure/` | the epi curve in a chunk | the curve in the PDF |
| `step-02-cross-reference/` | label, caption and `@fig-curve` | "Figure 1" in the text and under the chart |
| `step-03-more-figures/` | incidence, CFR, pyramid and trend figures | five figures in the report |
| `step-04-alt-text/` | `fig-alt` on the curve | the same PDF; the chart is now described |

## The code you write
`````
@fig-curve shows how the outbreak developed week by week.

```{r}
#| label: fig-curve
#| fig-cap: "Cases by reporting week."
#| fig-alt: "Bar chart of cases per week ... peak in W42."
#| fig-width: 7
#| fig-height: 2.8
epi_curve(linelist)
```
`````

## The ideas
| Idea | Meaning |
|---|---|
| label `fig-...` | A name for the figure. It must start with `fig-`. It makes the number and the link possible |
| `fig-cap` | The caption printed under the figure, with its number |
| `@fig-curve` | In the text: becomes "Figure 1", and a link to it |
| `fig-alt` | A description for readers who cannot see the chart; good practice and often required |
| `fig-width` / `fig-height` | Size in inches. Short and wide (7 by 2.8) fits several figures on a page |
| `fig-format: png`, `fig-dpi: 200` | Sharp images for the PDF (set in the YAML header) |

## What the report shows
Five numbered figures with captions. In the text, "@fig-curve" appears as "Figure 1". The epi curve peaks at W42 (102 cases).

## Common mistakes
| Problem | Fix |
|---|---|
| The text shows `@fig-curve` literally | The chunk label is not `fig-curve`, or the label line is missing. Labels must start with `fig-` |
| The figure is too tall and pushes the text to a new page | Lower `fig-height` to 2.8 or 3 |
| Figure numbers jump (1, 3) | A figure chunk has a label starting with `fig-` but is hidden or repeated. Check the labels are unique |
| The figure looks blurry | Add `fig-format: png` and `fig-dpi: 200` under `format: typst:` |

## Next
Lesson 4.4: tables that read well.
