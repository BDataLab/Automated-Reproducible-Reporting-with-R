# Lesson 1.4: Import and inspect the data: RECORDING SCRIPT
**Target length:** 10 minutes of finished video (about 640 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01` to `step-04`, `code/end.R`

## Before you record
- [ ] A fresh project; `scripts/` empty; R session restarted (Session → Restart R)
- [ ] Open the raw file `data/raw/linelist_2026-W40.csv` in a **text editor** (not Excel) to show on screen
- [ ] A new empty script ready: File → New File → R Script; save it as `scripts/01-clean.R`
- [ ] Console and script panes visible; font size 18
- [ ] Have the 4 step files open in tabs to compare at the end

---

## [0:00] Hook
**SCREEN:** The raw CSV in a text editor.
**SAY:**
"This is a week of raw data, exactly as it arrived. Look closely. In the state column, I can already see Borno spelled with a capital B, and in another row in full capitals. In sex, F and female and m. This is what real data looks like, and in this lesson we take the first step to deal with it: we open it in R, and have a good look."

## [0:45] Start the script
**SCREEN:** New R script, saved as `scripts/01-clean.R`.
**SAY:**
"Create a new script and save it in your scripts folder as zero one, clean, dot R. This file will grow over the next five lessons, until it cleans a whole week of data. Everything we type today goes in this file. If you want to follow along exactly, my files are in the code folder: one for every step."

## [1:20] Step 1: libraries and the week
**TYPE:** (step-01-libraries.R)
```r
# 01-clean.R
# Module 1 project: clean one week of the raw line list.

library(readr)
library(dplyr)
library(stringr)
library(lubridate)
library(here)

week <- "2026-W40"   # the week we are cleaning
```
**SAY:**
"First, a comment: any line starting with a hash is a note for humans, and R ignores it. Then we load our packages with library: readr reads files, dplyr works with tables, stringr is for text, lubridate for dates, and here for file paths.

Then one small line that will save us trouble later. We store the week we are cleaning in a variable called week. When we want to clean a different week, we change this one line, and nothing else."
**DO:** Select all lines, press Control Enter. Show the console printing nothing (no errors).

## [3:00] Step 2: import
**TYPE:** (step-02-import.R)
```r
raw <- read_csv(here("data", "raw", paste0("linelist_", week, ".csv")),
                col_types = cols(.default = col_character()))
```
**SAY:**
"Now the import. read_csv reads a CSV file. Inside it, here builds the path from the project root, and paste zero builds the file name by joining the pieces: linelist, underscore, the week, dot csv. That produces linelist, 2026 W40, dot csv.

And now an important detail. col_types equals cols, default equals col_character. This says: read every column as plain text. Why? Because R tries to guess whether a column is a number or a date, and with messy data it guesses wrong. For example, some of our dates are written year first and some day first. If we let R guess, it may quietly damage them. So we read everything as text, and convert each column carefully ourselves, later."
**DO:** Run it. In the Environment pane, show `raw` with 101 observations of 9 variables.

## [4:50] Step 3: glimpse
**TYPE:** (step-03-glimpse.R)
```r
glimpse(raw)
cat("Rows:", nrow(raw), " Columns:", ncol(raw), "\n")
```
**SAY:**
"Now let us look. glimpse shows each column, its type, and the first few values. Everything says chr, short for character, which is text. We asked for that. And the cat line prints: rows, 101, columns, 9. So we have 101 rows and 9 columns.

Look at the values. In sex, the first rows say F, F, male, female, m. And in age, I can see nine nine nine. That is not a real age. We will come back to this."

## [6:10] Step 4: peek with the pipe
**TYPE:** (step-04-peek.R)
```r
raw |>
  select(case_id, report_date, state, age, sex, outcome) |>
  head(8)
```
**SAY:**
"One more way to look. This line uses the pipe, vertical bar, greater than. Read it as 'and then'. Take raw, and then select six columns, and then show the first eight rows. The pipe lets us build up steps one at a time, in the order we think of them. You will use it constantly."
**DO:** Run it. Point at the 999 and the mixed sex values in the printed table.

## [7:20] A mistake worth knowing
**DO:** Change `week` to `"2026-W4"` and run the import line. Show the red error: file does not exist.
**SAY:**
"If you make a typo in the week, R tells you exactly which file it could not find. Read the message: it shows the path. Here, W4 instead of W40. Fix the typo, run again, and it works. Error messages are not scary. They are clues."
**DO:** Fix it. Run again.

## [8:10] Compare with the step files
**SCREEN:** Show the four step files side by side with the live script.
**SAY:**
"At any time, you can compare your script with my step files. Each one holds everything up to that step. If you are stuck at step three, open the step three file, and you are back on track."

## [8:50] Wrap-up
**SCREEN:** Slide: "import as text · glimpse · nrow/ncol · head · pipe".
**SAY:**
"Let us recap. You read a CSV file as text, so R does not guess. You looked at it with glimpse, counted its rows and columns, and previewed it with the pipe. And already, with your own eyes, you spotted a few problems. In the next lesson, we become detectives, and find all of them, before we clean anything. Your practice for now: import a different week, number thirty-six, and answer three questions. The ticks will tell you how you did."

---

## After recording
- [ ] Zoom the screen on the `999` and the sex values when pointed out
- [ ] On-screen text for each typed block
- [ ] Add chapter markers: Step 1, Step 2, Step 3, Step 4, Mistake
