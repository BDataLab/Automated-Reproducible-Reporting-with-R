# Lesson 2.3: All weeks in one run: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-list-files/`, `step-02-read-all/`, `step-03-combine-and-clean/`, `step-04-check-with-key/`

## Before you record
- [ ] Load `lesson-02/code/end/` files; restart R
- [ ] Move any W47 file OUT of `data/raw/` (exactly 12 files)
- [ ] Expected: 12 files; rows per file 23, 35, 70, 79, 95, 101, 88, 107, 82, 71, 57, 53; 861 raw; 847 clean

---

## [0:00] Hook
**SCREEN:** Folder with 12 files.
**SAY:**
"So far one week. Today all twelve, in one run. No loops written by hand, no copy and paste. Three ideas: find the files, read them all, stack them."

## [1:00] Step 1: find the files
**TYPE:** (step-01-list-files) `files`, `cat("Files found:", length(files))`.
**SAY:**
"list.files with a pattern. The pattern says: starts with linelist underscore, ends with dot csv. full.names equals TRUE gives the full path. We found twelve."

## [3:00] Step 2: read them all with map
**TYPE:** (step-02-read-all) `raw_weeks`, `names()`, `map_int(raw_weeks, nrow)`.
**DO:** Run; point at W42 = 107.
**SAY:**
"map takes a list of things and a function, and applies the function to each. Here: for each file, read_raw_week. The result is a list of twelve tables. I name them with the file names, and map_int with nrow counts the rows of each. Twenty-three, thirty-five, seventy... the biggest is week forty-two, with a hundred and seven."

## [5:30] Step 3: combine and clean
**TYPE:** (step-03-combine-and-clean).
**SAY:**
"list_rbind stacks the twelve tables into one: eight hundred and sixty-one rows. And now the payoff: one call to clean_linelist cleans all twelve weeks at once. Eight hundred and forty-seven rows. Fourteen rows disappeared: duplicates."

## [7:30] A planned mistake
**DO:** Create `data/raw/linelist_old.csv` (copy of W35); run; show 13 files; delete it.
**SAY:**
"Let me copy a stray file into data/raw, called notes dot txt. Does the pipeline break? No: the pattern ignores it. Now a file called linelist_old.csv: the pattern matches it! The row count changes. Lesson: be strict with your patterns and keep the raw folder clean."

## [9:00] Step 4: check with the answer key
**TYPE:** (step-04-check-with-key).
**SAY:**
"Last, the proof. The answer key covers these twelve weeks. Same case IDs? Yes. Eight hundred forty-seven cases, twelve weeks."

## [10:30] Recap
**SCREEN:** Recap slide.
**SAY:**
"Find, read, stack, clean, check. Next: not just fixing problems, but recording them."
