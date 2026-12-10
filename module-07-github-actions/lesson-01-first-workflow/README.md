# Lesson 7.1: Your first workflow
**Video length:** about 11 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Understand what GitHub Actions is: a computer you borrow, that follows a file
- Write `.github/workflows/build-site.yml`
- Run it by hand from the Actions page
- Run it on every push

## Step files (`code/`)
Each step folder holds the files of your project at that point (`.github/workflows/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 7.1, your project needs the files from Modules 3, 5 and 6 (the Module 6 end files: `module-06-dashboards-and-deployment/lesson-07-keep-it-up-to-date/code/end/`). The `.github` folder starts with a dot: it may be hidden in your file explorer.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-hello/` | a workflow with one job and one step that prints a line | a green tick and `Hello from GitHub Actions` in the log |
| `step-02-checkout/` | `actions/checkout` and a step that lists the files | the log lists your project files |
| `step-03-run-on-push/` | `on:` gets `push` and `workflow_dispatch` | the workflow starts by itself on every push to `main` |

## The code you write
`````
name: Build site

on:
  push:
    branches: [main]
  workflow_dispatch:          # a button on GitHub: "Run workflow"

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Get the project files
        uses: actions/checkout@v7

      - name: List the files
        run: ls -la
`````

## The ideas
| Idea | Meaning |
|---|---|
| GitHub Actions | Free computers (for a public repository, and a monthly allowance for a private one) that GitHub starts for you, to run the steps in a file |
| workflow | One YAML file in `.github/workflows/`. The folder and its name are fixed |
| `on:` | The triggers: what starts the workflow. A push, a schedule, a button |
| job | A list of steps run on one machine. Each job starts on a clean machine |
| `runs-on` | The kind of machine. `ubuntu-latest` is a Linux computer: cheap and fast |
| step | One thing to do. Either `uses:` (an action someone wrote) or `run:` (a command) |
| `actions/checkout` | Copies your repository onto the machine. Without it the machine has no files |
| YAML | Indentation is the structure: two spaces per level, never tabs. A dash starts a list item |

## What you should see
On GitHub, the **Actions** tab shows a run called *Build site* with a green tick. Open it: the job `build` has two steps, and the second one prints the files of your project (including `site/`, `R/` and `scripts/`). You can start it again with **Run workflow**.

## Common mistakes
| Problem | Fix |
|---|---|
| The Actions tab shows nothing | The file must be in `.github/workflows/` (with the dot) and end in `.yml`, and you must have pushed it to GitHub |
| `Invalid workflow file` | A YAML error: look at the line number. Usually the indentation, or a tab |
| The workflow does not start on push | The push was to another branch. `branches: [main]` listens to `main` only |
| There is no Run workflow button | `workflow_dispatch:` is missing from `on:`, or the file is not on the default branch |
| `ls: cannot access` or an empty list | `actions/checkout` is missing or comes after the step that needs the files |

## Next
Lesson 7.2: set up R and Quarto on the machine, and build the site.
