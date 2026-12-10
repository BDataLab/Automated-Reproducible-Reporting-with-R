# Lesson 2.1: From one script to a function: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-function/`, `step-02-use-it/`, `step-03-compare-with-key/`, `step-04-argument/`

## Before you record
- [ ] Fresh project with Module 1 finished (or `project-template`); open RStudio with an empty `scripts/02-pipeline.R`
- [ ] Have your Module 1 `scripts/01-clean.R` open in a tab to show the cleaning chain
- [ ] Expected results: 98 rows after cleaning W40; matches the key; 5 vs 15 missing ages with max_age 110 vs 60
- [ ] Create the empty `R/` folder beforehand if it does not exist

---

## [0:00] Hook: the 12-week problem
**SCREEN:** Module 1 script, `week <- "2026-W40"` highlighted. Then a slide: 1 script x 12 weeks = 12 places to fix.
**SAY:**
"Last module you cleaned one week. Your manager now says: do all twelve. You could copy the script twelve times and change one line. And then one day you find a bug, and you have to fix it in twelve places. There is a better way: a function. Today we turn the cleaning code into one."

## [1:30] What is a function?
**SCREEN:** Slide: `clean_linelist(raw)` as a box with an arrow in and an arrow out.
**SAY:**
"A function is a recipe with a name. You give it ingredients, which we call arguments, and it gives you back the result. You already use functions all the time: mean, read_csv, mutate. Today we write our own."

## [2:30] Step 1: move the chain into a function
**TYPE:** (step-01-function) the whole file, pasting the chain from `01-clean.R` and renaming `clean`/`raw` to match.
**DO:** Save, run, show an empty console. Say: "nothing printed, because defining is not running."
**SAY:**
"I open a new file, R slash clean_linelist dot R. At the top the libraries. Then: clean_linelist arrow function of raw, open brace. Inside, the same chain as last module, starting from raw. Notice it ends with epi_week. The last thing inside the braces is what comes back. I close the brace. And now watch what happens when I run this file: nothing. That is correct. The file only defines the recipe. It does not cook anything."

## [5:30] Step 2: use it
**TYPE:** (step-02-use-it) libraries, `source(here("R","clean_linelist.R"))`, `week`, `read_csv(... col_types = cols(.default = col_character()))`, `clean <- clean_linelist(raw)`, `cat("Rows after cleaning:", nrow(clean), "\n")`.
**DO:** Run. Point at 98.
**SAY:**
"In the pipeline script I load the libraries, then source the file. source runs it, so the function now exists. Then the same as before: set the week, read the file as text, and call clean_linelist on raw. Ninety-eight rows, the same number as last module."

## [7:00] A planned mistake
**DO:** Session, Restart R. Run just `clean <- clean_linelist(raw)`. Show `could not find function`. Then run the whole script.
**SAY:**
"Let me show the error you will meet most often. I restart R, and run only the last lines, without source. Could not find function. Why? A fresh R knows nothing. The fix: run source first. And remember: if you change the function file, source again."

## [8:00] Step 3: prove it still matches
**TYPE:** (step-03-compare-with-key) the key block with `stopifnot(setequal(clean$case_id, key$case_id))`.
**DO:** Run. Point at the matching message.
**SAY:**
"Is it still correct? We have the answer key. I read it, keep only the same week, and ask: are the case IDs identical? stopifnot stops the script if not. It does not, so we are safe."

## [9:30] Step 4: an argument
**TYPE:** (step-04-argument) changed signature and the `argdemo` lines.
**DO:** Run; read the printed line aloud.
**SAY:**
"Functions can have settings. I add a second argument, max_age equals 110. That is a default. Inside, where we said 110, I now write max_age. I can still call the function the old way, but I can also call it with max_age equals 60. Strict version: fifteen missing ages instead of five."

## [11:00] Recap and next
**SCREEN:** Recap slide, then 'Next: 2.2'.
**SAY:**
"One function, one file, one copy of the logic, and a way to prove it is right. Next lesson: functions that find and read the weekly files, so we can do all twelve."
