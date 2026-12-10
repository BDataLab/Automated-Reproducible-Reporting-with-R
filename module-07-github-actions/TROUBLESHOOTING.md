# Module 7 troubleshooting

| Problem | Likely cause | Fix |
|---|---|---|
| The Actions tab shows no workflow | The file is not in `.github/workflows/`, or it was not pushed, or it is not on the default branch | Check the path (with the dot), the extension `.yml`, and push |
| `Invalid workflow file` | A YAML error: indentation or a tab | Read the line number. Two spaces per level, never tabs. Run `scripts/07-check-workflow.R` |
| YAML error on a `run:` line | A colon followed by a space inside plain text (`See the run: ...`) | Remove the colon, quote the whole text, or use `run: |` |
| No Run workflow button | `workflow_dispatch:` is missing, or the file is not on the default branch | Add it and push to the default branch |
| The schedule never runs | Not on the default branch, or the repository was inactive for 60 days, or GitHub is late | Push something; test with a cron a few minutes ahead, then change it back |
| It runs at the wrong hour | Schedules are in UTC | Convert: Abuja is UTC+1 |
| `there is no package called ...` | The package is missing from `packages:` | Add `any::name` |
| `quarto: command not found` | The Quarto step is missing or after the build step | Add `quarto-dev/quarto-actions/setup@v2` before the build |
| `cannot open file '...csv'` on GitHub only | The file is not committed, or its name has different capital letters | `git status`; Linux treats `Data.csv` and `data.csv` as different |
| The build fails with an empty week | `$WEEK` was written inside quotes | Write `$WEEK` without quotes in `run:` |
| `Resource not accessible by integration` | A missing `permissions:` entry | Add what the step needs (`pages: write`, `id-token: write`, `issues: write`) |
| `Get Pages site failed` or `HttpError: Not Found` | Pages is not set to GitHub Actions | Settings, Pages, Source: GitHub Actions |
| The deploy job is skipped | The build job failed | Open the build log: fix, push |
| The summary box is empty | The step did not append to the file | `>> "$GITHUB_STEP_SUMMARY"` |
| The summary is missing after a failure | The step lacks `if: always()` | Add it |
| It passes on my computer and fails on GitHub | A package, a file, or a case difference | Compare: clean machine, Linux, committed files only |
| The checker says no trigger but there is `on:` | YAML reads `on` as TRUE | Use `R/workflow_helpers.R` from lesson 7.6 |
| A secret was pushed by mistake | It is in the history | Make it invalid at the service that issued it, then remove it |
| `gh: command not found` on your computer | `gh` is installed on GitHub's machines, not necessarily on yours | Test that step on GitHub |
| The first run is slow | Packages are being installed | Expected: later runs use the cache |

## Still stuck?
1. Open the run, click the red step, read the **last** lines of its log.
2. Run `Rscript scripts/07-preflight.R` on your computer.
3. Compare your file with the `code/end/` snapshot of the lesson.
4. Make the problem smaller: go back to the hello workflow of lesson 7.1, then add steps one at a time.
