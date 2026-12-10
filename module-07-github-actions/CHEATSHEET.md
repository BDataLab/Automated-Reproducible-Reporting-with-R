# Module 7 cheatsheet

## The shape of a workflow
```
name: Build site

on:
  schedule:
    - cron: "0 6 * * 1"            # every Monday 06:00 UTC
  push:
    branches: [main]
    paths: ["data/raw/**", "R/**", "site/**", "scripts/**"]
  workflow_dispatch:
    inputs:
      week:
        description: "Week to build"
        required: false
        default: ""

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: pages
  cancel-in-progress: false

jobs:
  build:
    runs-on: ubuntu-latest
    timeout-minutes: 30
    steps:
      - name: Get the project files
        uses: actions/checkout@v7
      - name: Set up R
        uses: r-lib/actions/setup-r@v2
        with:
          use-public-rspm: true
      - name: Set up Quarto
        uses: quarto-dev/quarto-actions/setup@v2
      - name: Install the R packages
        uses: r-lib/actions/setup-r-dependencies@v2
        with:
          packages: |
            any::here
            any::readr
      - name: Build the site
        env:
          WEEK: ${{ inputs.week }}
        run: Rscript scripts/06-build-site.R $WEEK
```

## Cron
| Text | Meaning |
|---|---|
| `0 6 * * 1` | Monday 06:00 UTC |
| `30 7 * * 3` | Wednesday 07:30 UTC |
| `0 5 1 * *` | the 1st of each month, 05:00 UTC |

Order: minute, hour, day of the month, month, day of the week (0 = Sunday).

## Steps
| You write | Meaning |
|---|---|
| `uses: owner/action@v2` | run a ready-made action, at a version |
| `run: command` | run a command in a shell |
| `env:` | variables for this step |
| `if: failure()` | only after a failure |
| `if: always()` | always, even after a failure |
| `needs: build` | (on a job) wait for the build job |
| `with:` | the settings of an action |

## Summary and artifacts
```
run: Rscript scripts/07-step-summary.R >> "$GITHUB_STEP_SUMMARY"
uses: actions/upload-artifact@v7      # with: name, path
```

## Safe habits
1. Pin versions: `@v7`, never `@main`
2. No secrets in files: Settings, Secrets and variables, Actions, then `${{ secrets.NAME }}`
3. Inputs through `env:`, never inside `run:`
4. The least `permissions:`, never `write-all`
5. A `timeout-minutes` on every job

## Before you push
```
Rscript scripts/07-check-workflow.R       # the workflow file
Rscript scripts/07-preflight.R 2026-W44   # checker + build + summary
```

## Publish with GitHub Pages
Settings, Pages, Source: **GitHub Actions**. Jobs: `build` (uploads `docs/` with `upload-pages-artifact`), `deploy` (`needs: build`, `environment: github-pages`, `deploy-pages`).
