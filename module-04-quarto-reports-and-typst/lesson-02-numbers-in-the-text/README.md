# Lesson 4.2: Numbers in the text
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Compute the numbers once, in a chunk
- Put them into sentences with inline code: `` `r total` ``
- Turn the Module 3 key messages into a bullet list
- Round and format numbers so they read well

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. Render `reports/sitrep.qmd` to see the result.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-values/` | the number objects in the setup chunk | no change to the PDF yet |
| `step-02-inline/` | the Summary sentence with inline code | "847 cases" in a sentence |
| `step-03-key-messages/` | `results: asis` and the 5 key messages as bullets | a bullet list in the PDF |

## The code you write
`````
total     <- nrow(linelist)
top_state <- by_state$state[1]
top_n     <- by_state$cases[1]

Between `r first_week` and `r last_week`, **`r total` cases** were reported.
`r top_state` reported the most cases (`r top_n`, or `r top_pct`% of the total).
`````

## The ideas
| Idea | Meaning |
|---|---|
| inline code | `` `r total` `` is replaced by the value of `total` when the report is rendered |
| compute once | Calculate in a chunk, write in the text. Never retype a number |
| `results: asis` | Tells Quarto to treat what the chunk prints as report text, not as output to show |
| `cat(paste0("- ", x), sep = "\n")` | Prints each sentence as a bullet line |
| `**bold**` | Two stars around words make them bold |

## What the report shows
The Summary reads: *Between 2026-W35 and 2026-W46, **847 cases** were reported in 6 states over 12 weeks. Borno reported the most cases (276, or 32.6% of the total).* Below it, the five key messages as bullets.

## Common mistakes
| Problem | Fix |
|---|---|
| The PDF shows `r total` as text | The backticks or the `r` are wrong. It must be one backtick, `r`, a space, the object, one backtick |
| `object 'total' not found` in the text | The object is made in a chunk that comes later, or the chunk has an error. Chunks run top to bottom |
| The bullets show as one line with `- ` | The chunk needs `#| results: asis` |
| A number shows as `32.55` | Round it in the chunk: `round(x, 1)` |

## Next
Lesson 4.3: figures with captions and references.
