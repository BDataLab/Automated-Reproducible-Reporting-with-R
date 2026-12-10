# Lesson 7.5: Publish with GitHub Pages
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Switch GitHub Pages to "GitHub Actions" as its source
- Give the workflow the permissions it needs
- Upload `docs/` as the site
- Add a second job that deploys it

## Step files (`code/`)
Each step folder holds the files of your project at that point (`.github/workflows/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 7.1, your project needs the files from Modules 3, 5 and 6 (the Module 6 end files: `module-06-dashboards-and-deployment/lesson-07-keep-it-up-to-date/code/end/`). The `.github` folder starts with a dot: it may be hidden in your file explorer.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-permissions/` | `permissions:` with `pages: write` and `id-token: write` | the workflow may publish |
| `step-02-upload-pages/` | `actions/upload-pages-artifact` with `path: docs` | the site is packaged |
| `step-03-deploy-job/` | a job `deploy` with `needs: build`, `environment: github-pages` and `actions/deploy-pages` | the site is online |

## The code you write
`````
permissions:
  contents: read
  pages: write
  id-token: write

jobs:
  build:
    # ... the steps from lesson 7.4, and then:
      - name: Upload the site
        uses: actions/upload-pages-artifact@v5
        with:
          path: docs

  deploy:
    needs: build
    runs-on: ubuntu-latest
    timeout-minutes: 10
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    steps:
      - name: Publish to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v5
`````

## The ideas
| Idea | Meaning |
|---|---|
| two jobs | `build` makes the site; `deploy` publishes it. The deploy job starts only if the build worked: `needs: build` |
| `permissions:` | What the run is allowed to do. The default is small on purpose. Give only what is needed: read the code, write to Pages, and an identity token (`id-token`) that proves the run is yours |
| source: GitHub Actions | In the repository: Settings, Pages, Build and deployment, Source: GitHub Actions. Without it the deploy fails |
| `environment: github-pages` | A named place a deployment goes to. It shows the address of the site on the run page |
| `upload-pages-artifact` | Packages the folder `docs/` for the deploy job |
| `docs/` in the repository | You no longer need to commit `docs/`: the workflow builds it. Keep it out of `git` if you want |
| public means public | A GitHub Pages site is public to the whole world, even for a private repository on some plans. Publish only what may be public |

## What you should see
After a successful run, the `deploy` job shows the address of the site: `https://<your-name>.github.io/<repository>/`. Open it: the dashboard, the Reports button, the table of PDFs. The run page also shows two jobs joined by a line: `build`, then `deploy`.

## Common mistakes
| Problem | Fix |
|---|---|
| `Resource not accessible by integration` | The `permissions:` block is missing `pages: write` or `id-token: write` |
| `Get Pages site failed` or `HttpError: Not Found` | Pages is not enabled for the repository: Settings, Pages, Source: GitHub Actions |
| The site shows the README, or a 404 | The deployment source is still a branch: change it to GitHub Actions |
| The deploy job is skipped | The build job failed: the deploy waits for it (`needs: build`) |
| The site has no PDFs | `copy_reports()` ran before the reports existed. Run the whole build script, not just `quarto render site` |

## Next
Lesson 7.6: keep the workflow safe and tidy, and check it before you push.
