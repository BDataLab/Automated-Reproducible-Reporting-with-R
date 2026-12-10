# Module 2 troubleshooting
| Symptom | Likely cause | Fix |
|---|---|---|
| `could not find function "clean_linelist"` | You did not `source()` the file, or R was restarted | Run `source(here("R", "clean_linelist.R"))` |
| You changed a function but nothing changes | The old version is still in memory | `source()` the file again |
| `Files found: 0` | Wrong working folder, or no files in `data/raw/` | Check `here()`; open the project (`.Rproj`) |
| Raw rows are not 861 | Extra or missing files in `data/raw/` (W47 before lesson 2.7, a stray `linelist_old.csv`) | Keep exactly the files the lesson expects |
| `Matches the answer key` fails | The cleaning code changed, or you compared weeks the key does not cover | Compare only the key's weeks; re-run from the lesson's `code/end/` |
| Data-quality log is all zeros | You gave `quality_log()` the clean table | Give it the raw table |
| `Data checks failed: ...` | The guard found a real problem | Read each line; fix the cause, never the guard |
| The guard never fails, even on broken data | You validated the wrong table, or the check is wrong | Test with a deliberately broken copy |
| `unknown state: Niger-` | The cleaning code does not handle `Niger-State` | Lesson 2.7: pattern `"(?i)[ -]*state$"` |
| `output/` files are missing | Folder not created | `dir.create(here("output"), showWarnings = FALSE)` |
| Warnings "package built under R 4.4.3" | Harmless: packages are newer than R | Ignore, or update R |
| `NAs introduced by coercion` | Text became a number | Expected for ages; we hide it with `suppressWarnings()` |
