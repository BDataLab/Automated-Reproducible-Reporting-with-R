# Lesson 6.6: Put it on the web
**Video length:** about 13 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Show the date of the data on the dashboard
- Add a `.nojekyll` file for GitHub Pages
- Check every link in the site automatically
- Publish the `docs/` folder (GitHub Pages, or Netlify Drop)

## Step files (`code/`)
Each step folder holds the files of your project at that point (`site/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 6.1, copy the Module 5 end files into your project (`module-05-parameterized-reporting/lesson-07-one-command/code/end/`), and `R/epi_functions.R` from Module 3.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-nojekyll/` | `write_nojekyll()` | an empty file `docs/.nojekyll` |
| `step-02-check-links/` | `check_links()`: a table of broken links | an empty table: all links work |
| `step-03-data-up-to/` | a value box `Data up to` with `params$week_to` | the dashboard says which week it shows |

## The code you write
`````
# R/site_helpers.R
write_nojekyll <- function(dir = here("docs")) {
  invisible(file.create(file.path(dir, ".nojekyll")))
}

check_links <- function(dir = here("docs")) {
  pages <- list.files(dir, pattern = "[.]html$", full.names = TRUE)
  found <- lapply(pages, function(p) {
    html  <- paste(readLines(p, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
    links <- str_match_all(html, "(?:href|src)=\"([^\"#?]+)")[[1]][, 2]
    links <- unique(links[!str_detect(links, "^(https?:|mailto:|data:|//)")])
    if (!length(links)) return(NULL)
    missing <- !file.exists(file.path(dirname(p), links))
    if (!any(missing)) return(NULL)
    tibble::tibble(page = basename(p), link = links[missing])
  })
  bind_rows(found)
}
`````

## The ideas
| Idea | Meaning |
|---|---|
| static site | Only files: HTML, images, PDFs. No server program runs. That is why it is cheap, fast and safe |
| hosting | A computer on the internet that gives your files to visitors. Free options: GitHub Pages, Netlify |
| GitHub Pages | Publishes a folder of your repository. Setting: Settings, Pages, Branch `main`, Folder `/docs` |
| `.nojekyll` | An empty file. It tells GitHub Pages to publish the folder exactly as it is |
| Netlify Drop | Drag the `docs/` folder onto the page <https://app.netlify.com/drop>: you get a web address in a minute |
| `check_links()` | Opens each page, finds every link to a file, and lists the ones that do not exist |
| `Data up to` | A reader must know how old a dashboard is: show the week |

## What you should see
`check_links()` returns a table with no rows (all links work). `docs/.nojekyll` exists. The dashboard has a fifth box, **Data up to 2026-W46**. If you break a link on purpose, `check_links()` lists the page and the missing file.

## Common mistakes
| Problem | Fix |
|---|---|
| GitHub Pages shows a 404 | Check Settings, Pages: branch `main`, folder `/docs`. And `docs/index.html` must exist |
| The pages have no style | The folder `site_libs/` was not uploaded. Upload the whole `docs/` folder |
| A page works on your computer but not on the web | A link has an absolute path (`C:/...`). `check_links()` will not catch it: search the pages for `file:///` |
| `check_links()` reports many links | A page links to a file that is not in `docs/`. Fix the source and build again |
| The site shows last week's data | The site is a copy: rebuild it and publish it again (lesson 6.7) |

## Next
Lesson 6.7: keep it up to date, with one command.
