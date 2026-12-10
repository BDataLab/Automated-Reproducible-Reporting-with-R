# Lesson 3.1: Time, place and person: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-load/` to `step-05-person/`

## Before you record
- [ ] Fresh project with `data/clean/` and `data/reference/`; empty `R/` and `scripts/` (or Module 2 finished)
- [ ] Expected: 847 cases, 12 weeks; Borno 276 (32.6%); Female 448 (52.9%); Suspected 542 (64.0%)
- [ ] Slide of the three questions ready

---

## [0:00] Hook: three questions
**SCREEN:** Slide: TIME, PLACE, PERSON.
**SAY:**
"Your data are clean. Now what? Every outbreak description starts with three questions: when, where, and who. Time, place and person. Today we answer all three, with one small function."

## [1:30] Step 1: load the clean data
**TYPE:** (step-01-load) libraries, `source`, `read_csv`, the `cat` line.
**SAY:**
"We read the clean line list from data slash clean. Eight hundred forty-seven cases, twelve weeks. The first thing we do with any data set: look at the size. If this number is not what you expect, stop and find out why."

## [3:00] Step 2: one function for counting
**TYPE:** (step-02-count-function) `count_pct`.
**SAY:**
"We will count cases many ways. Same idea each time: count, then add the percent. So a function. Count takes the columns you name; the three dots hand them on. Then percent equals cases divided by the total, times a hundred."

## [5:00] Time, place, person
**TYPE:** steps 03 to 05.
**DO:** Run each; point at the numbers.
**SAY:**
"Time: count by epi week. Twenty-three cases in week thirty-five, a hundred and two in week forty-two. Place: by state, sorted. Borno has a third of all cases. Person: sex and status. Fifty-three percent female. Sixty-four percent still suspected, only thirty-six percent confirmed."

## [8:30] A planned mistake
**DO:** Restart R; run `count_pct(...)` alone; show the error; run the whole script.
**SAY:**
"If I forget to source the functions file after editing it, R uses the old version, or says could not find function. Always source again."

## [10:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"One function, three questions. But counts hide something. Next: a picture of the outbreak over time, the epi curve."
