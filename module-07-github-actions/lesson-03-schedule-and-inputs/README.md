# Lesson 7.3: Every Monday, and any week
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Run the workflow on a schedule with `cron`
- Add a text input, `week`, to the Run workflow button
- Pass the week to the script safely, through `env:`
- Start a run when a new data file is pushed

## Step files (`code/`)
Each step folder holds the files of your project at that point (`.github/workflows/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 7.1, your project needs the files from Modules 3, 5 and 6 (the Module 6 end files: `module-06-dashboards-and-deployment/lesson-07-keep-it-up-to-date/code/end/`). The `.github` folder starts with a dot: it may be hidden in your file explorer.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-schedule/` | `schedule:` with `cron: "0 6 * * 1"` | a run every Monday at 06:00 UTC |
| `step-02-choose-the-week/` | `inputs: week` and `env: WEEK` | the button asks for a week |
| `step-03-new-data/` | `paths:` on the push trigger | a push of `data/raw/` starts a build |

## The code you write
`````
on:
  schedule:
    - cron: "0 6 * * 1"       # every Monday at 06:00 UTC
  push:
    branches: [main]
    paths:
      - "data/raw/**"         # a new weekly file
      - "R/**"
      - "site/**"
      - "scripts/**"
  workflow_dispatch:
    inputs:
      week:
        description: "Week to build, for example 2026-W44 (empty = the latest week)"
        required: false
        default: ""

# ... in the build step:
      - name: Build the site
        env:
          WEEK: ${{ inputs.week }}
        run: Rscript scripts/06-build-site.R $WEEK
`````

## The ideas
| Idea | Meaning |
|---|---|
| `cron` | Five fields: minute, hour, day of the month, month, day of the week. `0 6 * * 1` = minute 0, hour 6, any day, any month, Monday |
| UTC | Schedules use UTC time. Nigeria is UTC+1: 06:00 UTC is 07:00 in Abuja |
| a delay | A scheduled run can start a few minutes late, sometimes more when GitHub is busy. Do not use it for things that need the exact minute |
| inactive repositories | GitHub stops scheduled runs in a public repository after 60 days with no activity. Push something, or run it by hand, to wake it |
| `inputs:` | Questions the Run workflow button asks. Here: the week |
| `env:` for inputs | Never write `${{ inputs.week }}` inside `run:`: GitHub pastes the text into the command, so a person could type a command instead of a week. Put it in `env:` and use `$WEEK` |
| empty `$WEEK` | For a scheduled run the input is empty, so `$WEEK` disappears and the script uses the latest week |
| `paths:` | Start a push run only when these files change: a new weekly file, or the code |

## What you should see
The Actions tab says *Run workflow* with a box for the week. Run it with `2026-W44`: the site says 738 cases. Run it with the box empty: it says 847. Each Monday at 06:00 UTC a run starts by itself (you will see it only after the first Monday).

## Common mistakes
| Problem | Fix |
|---|---|
| The schedule never runs | Scheduled workflows run only from the default branch. Push the file there, and wait for the next time. You can test with a cron one minute ahead, then change it back |
| It runs at the wrong hour | The time is UTC, not your time |
| The build fails with an empty week | The script gets an empty text. Write `$WEEK` without quotes, in `run:`, so that an empty value disappears |
| `${{ inputs.week }}` in `run:` | Move it to `env:`. The checker of lesson 7.6 reports it as `injection` |
| The push trigger never starts | The files you changed are not in `paths:` |

## Next
Lesson 7.4: when it fails, and what to read in the summary.
