# Lesson 2.2: Read weeks with a function: RECORDING SCRIPT
**Target length:** 9 minutes of finished video (about 450 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-read-function/`, `step-02-week-file/`, `step-03-short-pipeline/`

## Before you record
- [ ] Load `lesson-01/code/end/` files into your project; restart R
- [ ] Expected: `source_file` first column; W40 still 98 clean rows
- [ ] Have the file explorer open at `data/raw/` to show the 12 file names

---

## [0:00] Hook
**SCREEN:** `data/raw/` folder with 12 files.
**SAY:**
"Our pipeline still starts with a long read_csv line and a path we typed. Two things will go wrong with twelve weeks: the path, and forgetting where a row came from. Two small functions fix both."

## [1:00] Step 1: read_raw_week
**TYPE:** (step-01-read-function) `read_raw_week`.
**DO:** Source the file; run `read_raw_week("data/raw/linelist_2026-W40.csv") |> glimpse()`; point at `source_file`.
**SAY:**
"This function takes a path and reads the file, all columns as text, and then adds a new column: source_file, with the file name. basename takes the folder away and keeps the name. dot before equals one puts the column first. Why? Later we will stack twelve files into one table, and if one row looks odd, I want to know instantly which file to open."

## [3:30] Step 2: week_file
**TYPE:** (step-02-week-file) `week_file`.
**DO:** Run `week_file("2026-W40")`; show the path.
**SAY:**
"Typing paths is risky. This function builds the path from the week name. here makes the path from the project folder, paste0 glues the pieces. Ask it for W40 and it gives the right path."

## [5:00] A planned mistake
**DO:** `read_raw_week(week_file("2026-W4O"))`; show the error; fix it.
**SAY:**
"What if I mistype the week? W4O with a letter O. We get a clear error: file does not exist. Good: it fails early, and loudly, not silently."

## [6:00] Step 3: the short pipeline
**TYPE:** (step-03-short-pipeline) `week`, `raw`, `clean`.
**DO:** Run; confirm 98.
**SAY:**
"Now the pipeline is three lines: choose the week, read it, clean it. Same answer: ninety-eight rows. The logic lives in the functions. The script reads like a sentence."

## [8:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"Two small functions, and a pipeline that reads like a sentence. Next: all twelve weeks, in one run."
