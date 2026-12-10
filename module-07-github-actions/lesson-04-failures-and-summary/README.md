# Lesson 7.4: When it fails
**Video length:** about 12 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Know what a red cross is: the exit status of your script
- Set a time limit on the job
- Write a summary on the page of the run
- Keep the manifest when the build fails

## Step files (`code/`)
Each step folder holds the files of your project at that point (`.github/workflows/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 7.1, your project needs the files from Modules 3, 5 and 6 (the Module 6 end files: `module-06-dashboards-and-deployment/lesson-07-keep-it-up-to-date/code/end/`). The `.github` folder starts with a dot: it may be hidden in your file explorer.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-time-limit/` | `timeout-minutes: 30` | a stuck job stops by itself |
| `step-02-step-summary/` | `scripts/07-step-summary.R` and a step that writes to `$GITHUB_STEP_SUMMARY` | a table of the reports on the run page |
| `step-03-keep-the-logs/` | `upload-artifact` with `if: failure()` | the manifest can be downloaded after a failed run |

## The code you write
`````
# scripts/07-step-summary.R
cat("## Weekly site build\n\n")
m <- read_csv(manifest_file, show_col_types = FALSE)
cat(sprintf("**%d reports** for %s: %d ok, %d failed.\n\n", nrow(m), m$week_to[1], sum(m$status == "ok"), sum(m$status != "ok")))
cat(sprintf("| %s | %s | %.1f |", m$state, m$status, m$seconds), sep = "\n")

# in the workflow
      - name: Write the summary
        if: always()          # also when the build failed
        run: Rscript scripts/07-step-summary.R >> "$GITHUB_STEP_SUMMARY"

      - name: Keep the manifest if the build failed
        if: failure()
        uses: actions/upload-artifact@v7
        with:
          name: manifest
          path: output/reports/manifest.csv
`````

## The ideas
| Idea | Meaning |
|---|---|
| exit status | The number a command returns: 0 = fine, anything else = failure. GitHub stops the job at the first step that fails and shows a red cross. This is why `quit(status = 1)` in module 6 mattered |
| `timeout-minutes` | Stops a job that runs too long. Without it a stuck job runs for up to 6 hours |
| `if: always()` | Run this step even when an earlier step failed |
| `if: failure()` | Run this step only when an earlier step failed |
| `$GITHUB_STEP_SUMMARY` | A file. Whatever Markdown you add to it is shown on the page of the run |
| artifact | A file the run keeps, for you to download later (for 90 days by default) |
| emails | GitHub emails the person who started the run when it fails. A scheduled run has no person, so use lesson 7.8's issue as well |

## What you should see
Open a finished run: under the title there is a *Weekly site build* box: `7 reports for 2026-W46: 7 ok, 0 failed.` and a table with each report. In a run that failed, the step is red, the summary still appears, and an artifact called `manifest` can be downloaded.

## Common mistakes
| Problem | Fix |
|---|---|
| The summary is empty | The step must write to the file: `>> "$GITHUB_STEP_SUMMARY"`. A plain `cat` only prints to the log |
| The summary step does not run after a failure | It needs `if: always()` |
| `No manifest found` | The reports step failed before writing it. Open the log of the build step |
| A run is still green when a report failed | Module 5's script exits with 1 only if a report failed; the build script of module 6 stops only for broken links. Decide what must turn the run red |
| The artifact is missing | `if-no-files-found: ignore` hides the problem: check the `path:` |

## Next
Lesson 7.5: publish the site from the workflow.
