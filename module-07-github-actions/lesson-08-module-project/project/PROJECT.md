# Module 7 project: tell me when the build fails

**Time:** 60 to 90 minutes · **File you change:** `.github/workflows/build-site.yml` · **Check:** `scripts/check-project.R`

## The brief
The Monday build runs at 06:00 while you sleep. If it fails, the old site stays online, and nobody knows. GitHub does send an email to the person who started a run, but a scheduled run has no person, and emails get lost.

Make a failed build **open an issue** in the repository: a visible to-do item, with a link to the run.

## What to build
In the `build` job, add a step that:
1. runs only when something before it failed (`if: failure()`);
2. runs `gh issue create` with a title (`The weekly site build failed`) and a body with a link to the run;
3. gets its permission from the workflow itself: the token `${{ github.token }}` in `env:` as `GH_TOKEN`, and `issues: write` in `permissions:`.

No password or token is typed anywhere in the file.

## Steps
1. Start from your project after lesson 7.7 (or copy `lesson-07-before-you-push/code/end/` into it, with the files from Modules 3, 5 and 6).
2. Open `.github/workflows/build-site.yml`. Add `issues: write` under `permissions:`.
3. After the step `Keep the manifest if the build failed`, add a new step named `Open an issue if the build failed`.
4. Give it `if: failure()`, an `env:` with `GH_TOKEN`, and the `run:` line with `gh issue create`. Build the link to the run from three values GitHub gives you: `${{ github.server_url }}`, `${{ github.repository }}` and `${{ github.run_id }}` (put them in `env:`, as `RUN_URL`, and use `$RUN_URL` in `run:`).
5. Run the checker on your file: `Rscript scripts/07-check-workflow.R`.
6. Run the pre-push script: `Rscript scripts/07-preflight.R 2026-W44`.
7. Run the project check: `Rscript scripts/check-project.R`.
8. Commit. Pushing it to GitHub is the real test: Settings, Actions, then press **Run workflow**. To see the issue appear, break the build on purpose in a test repository (for example, a wrong week: `2026-W99`).

## Checklist
- [ ] `issues: write` is in `permissions:`
- [ ] The step has `if: failure()`
- [ ] The token comes from `${{ github.token }}`, not from the file
- [ ] The run link is built from `env:` values
- [ ] `07-check-workflow.R` says no problems
- [ ] The check shows `All 9 checks passed`
- [ ] You have committed your work with a message that says what you changed

## Hints
<details><summary>Hint 1: the step</summary>

```
      - name: Open an issue if the build failed
        if: failure()
        env:
          GH_TOKEN: ${{ github.token }}
        run: gh issue create --title "..." --body "..."
```
`gh` (the GitHub command line) is already installed on GitHub's Ubuntu machines.
</details>

<details><summary>Hint 2: the link to the run</summary>

`RUN_URL: ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}` under `env:`, and `--body "See the run at $RUN_URL"` in `run:`.
</details>

<details><summary>Hint 3: the permission</summary>

Without `issues: write` the step fails with `Resource not accessible by integration`. Add it to the top-level `permissions:` block.
</details>

The full answer is in `solution/.github/workflows/build-site.yml`.

## Marking guide
| Level | What you did |
|---|---|
| Done | The step is there and the check passes |
| Good | You also tested a failure in a test repository and saw the issue |
| Excellent | You can explain why the token is not typed in the file, and why `$RUN_URL` is used instead of writing the three values in `run:` |

## Reflection (write 3 sentences)
1. Who reads the issue, and what should it say so that they know what to do?
2. What could go wrong if the workflow had `permissions: write-all`?
3. What would you add so that the director is told when the site is updated?

## Stretch ideas
- Add `assignees` to the issue, or a label that you made.
- Avoid a new issue every week while one is open: search with `gh issue list --state open --label bug` first.
- Send the summary of the run to a chat tool with a webhook kept in a **secret** (Settings, Secrets and variables, Actions).
