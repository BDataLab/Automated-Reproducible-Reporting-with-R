# Exercise 7.3: A Wednesday schedule and a week input
**Time:** 25 minutes · **Files:** `starter.yml`, `check.R`

## What to do
Open `starter.yml`. Make the workflow run by itself every **Wednesday at 07:30 UTC**, keep the manual button, and add a text input called `week`. The build step must pass the week to the script safely: through `env:`, never written inside `run:`.

## How to run it
Copy `starter.yml` to `.github/workflows/exercise.yml` in your project (make the folders if they do not exist) and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it reads your workflow and ticks what it finds. (The file is only read: nothing is sent to GitHub.)

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (with the files from Modules 3, 5 and 6 that the lesson needs).

## What you should see
```
Six ticks: valid YAML, a schedule, the cron line, the input, the env variable, and a safe run line.
```

## Hints
<details><summary>Hint 1</summary>

Cron has five fields: minute, hour, day of the month, month, day of the week. Wednesday is `3` (Sunday is `0`). Times are in UTC.
</details>

<details><summary>Hint 2</summary>

`on:` then `schedule:` then `- cron: "30 7 * * 3"`. Inputs go under `workflow_dispatch:` then `inputs:` then the name `week:`.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.yml`. In the build step: `env:` with `WEEK: ${{ inputs.week }}`, and `run: Rscript scripts/06-build-site.R $WEEK`.
</details>

## Stretch (optional)
Add a second `cron` line for the first day of every month at 05:00.
