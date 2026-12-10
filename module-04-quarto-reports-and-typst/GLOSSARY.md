# Module 4 glossary

| Word | Plain meaning |
|---|---|
| **Quarto** | A tool that turns a text file with writing and code into a finished document |
| **`.qmd`** | A Quarto file: plain text with YAML, Markdown and R chunks |
| **YAML header** | The block between two `---` lines at the top of the file: title, format, options |
| **Markdown** | Simple text marks: `# Heading`, `**bold**`, `- bullet` |
| **chunk** | A block of R code inside the report, between ```` ```{r} ```` and ```` ``` ```` |
| **chunk option** | A setting for one chunk, written on lines that start with `#|` |
| **Render** | Run the code and build the PDF |
| **`echo: false`** | Do not show the code in the report |
| **`include: false`** | Run the chunk, but show nothing |
| **inline code** | `` `r total` ``: R code inside a sentence, replaced by its value |
| **`results: asis`** | Treat what the chunk prints as report text or code, not as output |
| **label** | The name of a figure or table; starts with `fig-` or `tbl-` |
| **caption** | The text under a figure or above a table |
| **cross-reference** | `@fig-curve`: a link and the number of the figure in the text |
| **alt text** | A written description of a figure for readers who cannot see it |
| **`kable()`** | The function that turns a data frame into a report table |
| **Typst** | The engine that makes the PDF; a modern typesetting language |
| **template** | The layout of the report, written once and reused |
| **template partial** | A file that replaces part of Quarto's template; listed under `template-partials:` |
| **`set` rule** | Typst: change a default (`set page(...)`, `set text(...)`) |
| **`show` rule** | Typst: restyle one kind of element (`show heading...`) |
| **`context`** | Typst: lets a footer read the page counter |
| **raw Typst block** | ```` ```{=typst} ````: code sent straight to the PDF |
| **KPI box** | A box with one big number and a small label |
| **callout** | A shaded box with a title, made with `::: {.callout-note}` |
| **page break** | `{{< pagebreak >}}`: start a new page |
| **orphan heading** | A heading left alone at the bottom of a page |
| **appendix** | The last page: warnings and the method |
