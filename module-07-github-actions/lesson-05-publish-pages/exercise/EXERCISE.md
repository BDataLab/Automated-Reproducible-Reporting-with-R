# Exercise 7.5: A deploy job
**Time:** 25 minutes · **Files:** `starter.yml`, `check.R`

## What to do
Open `starter.yml`. The build job already uploads the site. Add the permissions that publishing needs, and a second job, `deploy`, that waits for the build and publishes to GitHub Pages.

## How to run it
Copy `starter.yml` to `.github/workflows/exercise.yml` in your project (make the folders if they do not exist) and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it reads your workflow and ticks what it finds. (The file is only read: nothing is sent to GitHub.)

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (with the files from Modules 3, 5 and 6 that the lesson needs).

## What you should see
```
Seven ticks: valid YAML, the three permissions, the deploy job, its dependency, its environment, the deploy action and a time limit.
```

## Hints
<details><summary>Hint 1</summary>

`permissions:` goes at the top level, next to `jobs:`. The key `id-token` has a dash, so it is written exactly like that.
</details>

<details><summary>Hint 2</summary>

`needs: build` makes the job wait. `environment:` can be a name only (`environment: github-pages`) or a block with `name:`. The deploy step is `uses: actions/deploy-pages@v5`.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.yml`.
</details>

## Stretch (optional)
Add `url: ${{ steps.deployment.outputs.page_url }}` under the environment, so the address of the site appears on the run page.
