# Exercise 7.1: Your first workflow
**Time:** 20 minutes · **Files:** `starter.yml`, `check.R`

## What to do
Open `starter.yml`. Finish the workflow: a name, a trigger you can press by hand, one job on an Ubuntu machine, and two steps: get the project files, then print a greeting.

## How to run it
Copy `starter.yml` to `.github/workflows/exercise.yml` in your project (make the folders if they do not exist) and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it reads your workflow and ticks what it finds. (The file is only read: nothing is sent to GitHub.)

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (with the files from Modules 3, 5 and 6 that the lesson needs).

## What you should see
```
Six ticks: valid YAML, the name, the trigger, the runner, the checkout step and the greeting.
```

## Hints
<details><summary>Hint 1</summary>

In YAML, a step in a list starts with a dash. A step has either `uses:` (an action someone wrote) or `run:` (a shell command).
</details>

<details><summary>Hint 2</summary>

The trigger is a key with no value: `workflow_dispatch:`. The runner is `runs-on: ubuntu-latest`.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.yml`. Mind the indentation: two spaces for each level, never tabs.
</details>

## Stretch (optional)
Add `push:` with `branches: [main]` to the triggers, and see what the check says.
