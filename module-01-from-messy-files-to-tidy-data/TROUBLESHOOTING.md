# Module 1 troubleshooting

| You see | Most likely cause | What to do |
|---|---|---|
| `expected 12 raw data files, found 0` | You opened the wrong folder | Open the **project-template** folder itself as the project |
| `could not find function "read_csv"` (or `here`, `str_detect`...) | A package was not loaded | Run the `library(...)` lines at the top of your script |
| `there is no package called 'xyz'` | The package is not installed | `install.packages("xyz")`, then restart R |
| `'data/raw/...W4.csv' does not exist` | A typo in `week` | It must look like `"2026-W40"` |
| A fix seems to do nothing | You did not assign the result | Write `clean <- clean |> ...` |
| `object 'clean' not found` | An earlier step has not been run | Run the whole script from the top (Session, Restart R, then Source) |
| Everything is `NA` after a date step | The date format order is wrong | Use `orders = c("Ymd", "dmY")` and check the raw text with `head(raw$onset_date)` |
| `Error: unknown state found` | Your check caught a state spelling that is not fixed yet | `count(clean, state)` and fix the step |
| `fatal: not a git repository` | Not in the project folder, or no `git init` | `cd` into the project, then `git init` |
| `src refspec main does not match any` | You pushed before the first commit | Commit first |
| `Author identity unknown` | Git does not know your name | `git config --global user.name "..."` and `user.email` |
| Push fails asking for a password | GitHub does not accept passwords | Use the browser sign-in, or GitHub Desktop |
| Weird characters (`â€`) in output | Encoding problem on Windows | Save files as UTF-8 |
| The self-check shows a cross and you cannot see why | Your result is close but not exact | Print your result and compare with the number in the exercise text |

## Still stuck?
1. Restart R (Session, Restart R) and run the script from the top.
2. Read the **last line** of the red error message.
3. Compare your file with the matching `code/step-NN-*.R`.
4. Ask in the course community with: the error text, the lesson number, and your code (never real data).
