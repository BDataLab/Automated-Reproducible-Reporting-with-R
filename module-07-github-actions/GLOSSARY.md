# Module 7 glossary

| Word | Plain meaning |
|---|---|
| **GitHub Actions** | A service that starts a computer for you and runs the steps of a file |
| **workflow** | One YAML file in `.github/workflows/`: when to run, and what to do |
| **trigger** | What starts a workflow: a push, a schedule, a button. Written under `on:` |
| **`workflow_dispatch`** | The trigger for the Run workflow button |
| **`cron`** | A schedule written as five fields: minute, hour, day of month, month, day of week |
| **UTC** | The time zone schedules use. Nigeria is UTC+1 |
| **job** | A list of steps run on one machine |
| **runner** | The machine that runs a job. `ubuntu-latest` is a Linux runner |
| **step** | One thing to do: `uses:` an action, or `run:` a command |
| **action** | A ready-made step someone wrote, such as `actions/checkout` |
| **YAML** | The file format of workflows. Indentation (two spaces) is the structure |
| **input** | A question the Run workflow button asks, such as `week` |
| **`env:`** | Variables for a step. The safe way to pass an input to a command |
| **cache** | Files GitHub keeps between runs, such as installed R packages |
| **exit status** | The number a command returns: 0 = fine, anything else = failure |
| **`if: failure()` / `if: always()`** | Run a step only after a failure / even after a failure |
| **`$GITHUB_STEP_SUMMARY`** | A file: Markdown added to it is shown on the page of the run |
| **artifact** | A file a run keeps for you to download |
| **`needs:`** | Makes a job wait for another job |
| **`permissions:`** | What a run is allowed to do. Give only what is needed |
| **`concurrency`** | Makes runs with the same group name take turns |
| **environment** | A named place a deployment goes to, such as `github-pages` |
| **secret** | A value kept in the repository settings and used as `${{ secrets.NAME }}`. Never written in a file |
| **`github.token`** | A key GitHub makes for each run. It expires at the end of the run |
| **pinned version** | An action used at a version (`@v7`), not at a branch (`@main`) |
| **dry run** | Doing the work on your own computer first |
