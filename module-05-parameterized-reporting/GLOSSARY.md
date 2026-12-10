# Module 5 glossary

| Word | Plain meaning |
|---|---|
| **parameter** | A value you can change from outside the report: a state, a week, a number |
| **`params:`** | The block in the YAML header that declares the parameters and their defaults |
| **`params$state`** | How the code reads the parameter `state` |
| **default** | The value used when you do not pass one (also what the Render button uses) |
| **`-P name:value`** | Sets a parameter when you render in the Terminal |
| **`quarto_render()`** | The R function that renders a Quarto file; from the `quarto` package |
| **`execute_params`** | The list of parameter values you give to `quarto_render()` |
| **`output_file`** | The name of the PDF (a name only, never a path) |
| **`metadata`** | Overrides YAML values (such as `subtitle`) for one render |
| **flag** | A TRUE/FALSE value, such as `is_all`, made once and used in many places |
| **`eval: !expr`** | A chunk option: run the chunk only when the expression is TRUE |
| **pipe table** | A Markdown table, written as text; `kable(format = "pipe")` prints one |
| **manifest** | A file that lists what a run made: one row per report, with its status |
| **`walk()`** | `purrr`: do something for each item, throw the results away |
| **`map()`** | `purrr`: do something for each item, keep the results in a list |
| **`pmap()`** | `purrr`: do something for each row of a table, passing columns by name |
| **`list_rbind()`** | Stack a list of tables into one table |
| **`tryCatch()`** | Run code, and run something else if it fails, instead of stopping |
| **`stop()`** | Stop with a message |
| **`Rscript`** | Run an R file from the Terminal, with no RStudio |
| **`commandArgs()`** | What you typed after the file name when you ran the script |
| **exit status** | The number a script gives back when it ends: 0 = success, 1 = failure |
| **as-of report** | A report that includes only the data up to a given week |
