# Lesson 1.2: Set up your workspace

**Video length:** about 11 minutes · **Practice:** 15 minutes · **Quiz:** 4 questions

## In this lesson

- Install R, an editor (RStudio or Positron) and Git
- Download the course **project template** and open it as a project
- Check everything works with `scripts/00-check-setup.R`
- Understand the folders, and why we use `here()` for file paths
- Install the packages for Module 1

## Install list

| Tool | What it is for | Where to get it |
|----|----|----|
| **R** (4.2 or newer) | The language we write in | cran.r-project.org |
| **RStudio** or **Positron** | The editor where you write and run R | posit.co (either one is fine; the course works with both) |
| **Git** | Tracks versions of your work (lesson 3) | git-scm.com |

Install R **first**, then the editor. Accept the default options.

## The project template

Unzip the `project-template` folder from the course download and put it somewhere easy to find (for example `Documents/outbreak-course`). It contains:

```         
project-template/
├── .here                     an empty marker file: "this folder is the project root"
├── data/
│   ├── raw/                  12 weekly files: NEVER edit these
│   ├── clean/                the official answer key (for checking your work)
│   └── reference/            state populations
├── R/                        helper code (including the self-check helper)
├── scripts/                  YOUR scripts go here
└── output/                   results your scripts create
```

## Why here()

Computers store files in different places. `read_csv("C:/Users/Ada/Desktop/my work/data.csv")` works only on Ada's computer. `here("data", "raw", "linelist_2026-W40.csv")` builds the path from the project root, so the same line works on **every** computer. The `.here` file tells `here()` where the root is.

## Common mistakes

| Problem | Fix |
|----|----|
| The check says "expected 12 raw data files, found 0" | You opened the wrong folder. Open the **project-template** folder itself, not its parent |
| `install.packages` fails | Check your internet connection; try again; choose a different CRAN mirror if asked |
| R is too old | Install the latest R from cran.r-project.org and restart the editor |
| "Git not found" | Install Git, then **restart** the editor |
| Windows: files opened from inside the zip | Right-click the zip, choose Extract All, and open the extracted folder |

## Files in `code/`

- `install-packages.R`: installs the five packages (safe to run twice)
- `here-demo.R`: shows what `here()` returns

## Next

Lesson 1.3: Git and GitHub essentials.
