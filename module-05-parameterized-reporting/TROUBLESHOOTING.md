# Module 5 troubleshooting

| Problem | Likely cause | Fix |
|---|---|---|
| `there is no package called 'quarto'` | The R package is not installed | `install.packages("quarto")` |
| `Error running quarto CLI from R` | The report itself failed | Render by hand to read the real error: `quarto render reports/sitrep.qmd -P state:Borno` |
| `object 'params' not found` | No `params:` block, or you ran the chunk by hand | Add `params:` to the YAML and render the whole report |
| `-P` seems ignored | The parameter name does not match the YAML | Names are case-sensitive: `state`, not `State` |
| The Render button ignores my parameter | The button uses the defaults | Render from the Terminal, or change the default |
| Empty or strange report for a state | The state name does not match the data | Use `Borno`, `Enugu`, `Kano`, `Lagos`, `Niger`, `Rivers` or `All` (lesson 5.6 checks it) |
| `attempt to index a nil value (field 'content')` | A table chunk with `label: tbl-...` produced no output | Remove the label; print a pipe table with `{#tbl-name}` at the end of its caption (lesson 5.2) |
| `@tbl-lga` appears as text | The table was skipped, or the label is missing | Mention a table only when it exists |
| The table shows `|---|---|` as text | Missing `#| results: asis` | Add it to the chunk |
| `output_file` error or the PDF is in the wrong place | A path was given | Give a name only; move the file with `file.rename()` |
| Only one PDF after the loop | The file name does not include the state | Check `report_name()` |
| `could not find function "list_rbind"` | `purrr` is older than 1.0 | `install.packages("purrr")` |
| `pmap()`: unused argument | A column of the table does not match an argument | Rename the column to match the argument |
| The banner still says the old weeks | `metadata` was not passed | Pass `metadata = list(subtitle = ..., period = ...)` |
| `Rscript` is not recognised | R is not on the PATH | Run it from the RStudio Terminal, or use the full path to `Rscript.exe` |
| `commandArgs()` is empty | You ran the file in RStudio | Arguments exist only with `Rscript` |
| Exit status is always 0 | No `quit(status = 1)` | Add it after the counts (lesson 5.7) |
| The whole run takes too long | Each report is a full render: about 5 seconds | Expected; run the weekly job once, not after every edit |

## Still stuck?
1. Render one report in the Terminal: `quarto render reports/sitrep.qmd -P state:Borno`. The last lines say what failed.
2. Open `output/reports/manifest.csv`: the `error` column shows the first line of each failure.
3. Compare your files with the `code/end/` snapshot of the lesson.
4. Make the problem smaller: render the national report first, then one state.
