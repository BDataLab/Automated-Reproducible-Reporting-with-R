# Lesson 7.6: Safe and tidy
**Video length:** about 13 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Make two runs wait for each other with `concurrency`
- Write a checker for the workflow file
- Know the rules: pinned versions, no secrets in files, inputs through `env:`, small permissions
- Check the file before you push

## Step files (`code/`)
Each step folder holds the files of your project at that point (`.github/workflows/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 7.1, your project needs the files from Modules 3, 5 and 6 (the Module 6 end files: `module-06-dashboards-and-deployment/lesson-07-keep-it-up-to-date/code/end/`). The `.github` folder starts with a dot: it may be hidden in your file explorer.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-concurrency/` | `concurrency: group: pages` | two publishes never run at once |
| `step-02-lint-helper/` | `check_workflow()` in `R/workflow_helpers.R` | a table of problems, one row each |
| `step-03-lint-script/` | `scripts/07-check-workflow.R` | exit status 0 or 1 |

## The code you write
`````
# R/workflow_helpers.R: some of the rules
for (job_name in names(wf$jobs)) {
  job <- wf$jobs[[job_name]]
  if (is.null(job[["runs-on"]]))        add("runs-on", job_name, "the job has no runs-on")
  if (is.null(job[["timeout-minutes"]])) add("timeout", job_name, "no timeout-minutes")
  for (i in seq_along(job$steps)) {
    step <- job$steps[[i]]
    if (!is.null(step$uses) && grepl("@(main|master)$", step$uses))
      add("pinned", label, "follows a branch that can change: use a version like @v2")
    if (!is.null(step$run) && grepl("\\$\\{\\{ *(github\\.event|inputs)\\.", step$run))
      add("injection", label, "an input is written inside run:")
  }
}

# Rscript scripts/07-check-workflow.R   ->  "Workflow looks fine"   or a table and exit status 1
`````

## The ideas
| Idea | Meaning |
|---|---|
| `concurrency` | Runs with the same group name wait for each other. `cancel-in-progress: false` lets a running publish finish |
| pin versions | `actions/checkout@v7` is a version. `@main` is whatever is on the branch today: it can change, or be attacked. Use versions |
| secrets | A password or token is never written in a file in the repository: anyone can read it, and the history keeps it. Use Settings, Secrets and variables, Actions, and `${{ secrets.NAME }}` |
| `github.token` | A key GitHub makes for each run. It expires when the run ends. Prefer it to a key you make |
| least permission | Give a workflow only the `permissions:` it needs. Never `write-all` |
| inputs through `env:` | From lesson 7.3: the text of an input is data, not a command |
| data | The repository holds the data the workflow reads. Real case data does not belong in a repository that others can see: keep it private, or fetch it from a secure place with a secret. This course uses simulated data |
| a checker | A short script that reads the workflow file and lists problems: you find them in a second, before you push |

## What you should see
`Rscript scripts/07-check-workflow.R` on the finished workflow prints `Workflow looks fine: no problems found`. If you change `actions/checkout@v7` to `@main`, it prints a table with the rule `pinned`, the job and step, and a message, then `1 problem(s) found in the workflow`, and exits with status 1.

## Common mistakes
| Problem | Fix |
|---|---|
| The checker says `the file is not valid YAML` | An indentation or tab problem: open the file and look near the line it reports by running `yaml::read_yaml()` yourself |
| The checker says `no trigger` for a file that has `on:` | YAML reads `on` as TRUE. The checker handles that: use the file from this lesson, not an older copy |
| A secret appears in the log as `***` | GitHub hides secrets in logs. If you see one, the secret is working |
| A key was pushed by mistake | Delete it from the service that issued it (make it invalid) first, then remove it from the file. Removing it from the file is not enough: the history keeps it |
| The checker finds nothing, but the run fails | It checks the shape of the file, not whether your code works: it is a first filter, not a test |

## Next
Lesson 7.7: run everything on your own computer before you push.
