# Exercise 7.2: Prepare the machine, then build
**Time:** 25 minutes · **Files:** `starter.yml`, `check.R`

## What to do
Open `starter.yml`. A new Ubuntu machine has nothing on it. Add the steps that set up R, set up Quarto, install the R packages (at least `here` and `readr`), and then run the build script. The order matters.

## How to run it
Copy `starter.yml` to `.github/workflows/exercise.yml` in your project (make the folders if they do not exist) and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it reads your workflow and ticks what it finds. (The file is only read: nothing is sent to GitHub.)

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (with the files from Modules 3, 5 and 6 that the lesson needs).

## What you should see
```
Six ticks: valid YAML, R, Quarto, packages, the build command, and the right order.
```

## Hints
<details><summary>Hint 1</summary>

Each step is an action with `uses:`: `r-lib/actions/setup-r@v2`, `quarto-dev/quarto-actions/setup@v2`, `r-lib/actions/setup-r-dependencies@v2`. The last step uses `run:`.
</details>

<details><summary>Hint 2</summary>

The packages go under `with:` as `packages: |` followed by one `any::name` per line.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.yml`.
</details>

## Stretch (optional)
Add `use-public-rspm: true` to the R step, and `cache-version: 1` to the packages step. What do they do?
