# Module 6 troubleshooting

| Problem | Likely cause | Fix |
|---|---|---|
| `format: dashboard` is not known | Quarto is older than 1.4 | Install the newest Quarto from <https://quarto.org> |
| `cannot open the connection` in the setup chunk | A wrong path. `site/` is a project: `here()` stops there | Use `../R/...` and `../data/...` inside `site/` |
| The value box shows the code | The chunk lacks `#| content: valuebox`, or the last line is not `list(...)` | Fix the chunk |
| The table shows `|---|` as text | Wrong table format for the web | `knitr::kable(format = "html")` |
| Only the last chart of a loop is shown | Charts in a loop are not printed by themselves | `print(plot)` |
| The loop's headings are shown as text | Missing `#| results: asis` | Add it |
| The tabs are stacked cards | Missing `{.tabset}` | Add it after `## Row` |
| `object 'params' not found` | No `params:` block in the dashboard's YAML | Add `params: week_to: "2026-W46"` |
| `cannot open file '../output/reports/manifest.csv'` | The Module 5 script has not run | `Rscript scripts/05-render-reports.R` (or the whole build script) |
| A link on the reports page says file not found | The PDF is not in `site/reports/` | Run `copy_reports()`, then build again |
| `docs/` is missing or empty | `output-dir` is wrong, or the render failed | `quarto render site` and read the last lines. `../docs` is relative to `site/` |
| The dashboard has no menu | A dashboard has its own bar | Use `nav-buttons` |
| GitHub Pages shows 404 | Wrong setting, or no `index.html` in `docs/` | Settings, Pages: branch `main`, folder `/docs` |
| The published site has no style | `site_libs/` was not uploaded | Upload the whole `docs/` folder |
| It works on my computer, not on the web | An absolute path in a link | Search the pages for `file:///` and `C:/` and fix the source |
| `quit(status = 1)` ends the script | `check_links()` found broken links | Print `broken`, fix the files, build again |
| The site shows last week's data | The site is a copy | Rebuild and publish again |
| The build takes a minute | The 7 reports are made first (about 40 s) | Expected. Use `quarto render site` alone when you only change the dashboard |

## Still stuck?
1. Render one page in the Terminal: `quarto render site/index.qmd`. The last lines say what failed.
2. Open `docs/index.html` from your hard disk: does it look right? Then the problem is publishing, not building.
3. Run `source("R/site_helpers.R"); check_links()`: it lists the broken links.
4. Compare your files with the `code/end/` snapshot of the lesson.
