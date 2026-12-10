# Lesson 1.5: Find the problems before you fix them: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 610 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01` to `step-07`

## Before you record
- [ ] Start from `lesson-04/code/end.R` loaded into `scripts/01-clean.R`; restart R and run it so `raw` exists
- [ ] Console visible; widen it so tibbles do not wrap
- [ ] Have a notebook or slide ready to build the **problem list** live
- [ ] Know the numbers: states 9 spellings; sex 8 codes; outcome and status 3 missing each; ages `unknown` (1), blank (3), `999`, `150`; 3 duplicate rows

---

## [0:00] Hook
**SAY:**
"Before a doctor treats you, they examine you. They do not start prescribing at random. Data cleaning works the same way: we inspect first, and fix second. If we rush to fix, we fix what we imagine is wrong, and miss what is really wrong. In this lesson we examine the data, column by column, and make a problem list. That list will tell us exactly what to fix."

## [0:40] Step 1: the state column
**TYPE:** (step-01-count-state.R)
```r
# 2. INSPECT: look before you clean -----------------------------------------
count(raw, state)
```
**SAY:**
"The magic function for this is count. It lists every different value in a column and how many times it appears. Let us try it on state. Run it. Look at the result. There are nine different values. But we know Nigeria's states are fewer than that. Here is Borno, with a capital B, fifty-five times. Here is BORNO in capitals, twice. Here is borno in lower case, once. And Borno State, with the word State, four times. They are all the same state. If we count cases per state now, Borno would be split into four groups, and each total would be wrong. Problem number one."
**DO:** Type "1. state spelled many ways" on the problem-list slide.

## [2:30] Step 2: sex
**TYPE:** (step-02-count-sex.R)
```r
count(raw, sex)
```
**SAY:**
"Next, sex. Eight different codes for two values: F, Female, female, little f, M, Male, male, little m. Same issue. Problem two."

## [3:20] Step 3: outcome and status
**TYPE:** (step-03-outcome-status.R)
```r
count(raw, outcome)
count(raw, status)
```
**SAY:**
"Outcome and status. Here the values are fine, but look: NA, three times, in each. NA is how R shows a missing value. Where did they come from? These cells were blank in the file. read_csv turned blanks into NA for us. So: problem three, some outcomes and statuses are missing. We will not invent values; we will leave them as missing, and be careful in later calculations."

## [4:30] Step 4: ages
**TYPE:** (step-04-ages.R)
```r
# Ages that are not plain numbers (blank, "unknown", ...)
raw |>
  filter(is.na(age) | !str_detect(age, "^[0-9]+$")) |>
  count(age)

# Ages that are numbers but impossible
raw |>
  mutate(age_number = suppressWarnings(as.numeric(age))) |>
  filter(age_number < 0 | age_number > 110) |>
  select(case_id, age)
```
**SAY:**
"Ages need two checks. First, which ages are not plain numbers? The pattern in quotes means: from the start to the end, only digits. The exclamation mark means 'not'. So we keep rows where age is missing or is not made only of digits, and count them. We find the word 'unknown' once, and three blanks.

Second, which ages are numbers, but impossible? as.numeric turns text into numbers, and suppressWarnings hides the warning about words that cannot become numbers. We keep ages below zero or above one hundred ten. And here they are: case 388 has an age of nine nine nine, and case 392 has one hundred fifty. Nobody is nine hundred ninety-nine. Those are typing mistakes, or codes for 'unknown'. Problem four."

## [6:40] Step 5: dates
**TYPE:** (step-05-dates.R)
```r
# Dates written day-first (29/09/2026) instead of year-first (2026-09-29)
raw |>
  filter(str_detect(onset_date, "/") | str_detect(report_date, "/")) |>
  select(case_id, report_date, onset_date) |>
  head(5)
```
**SAY:**
"Dates. Most are written year, month, day, with dashes. But some use slashes, in day, month, year order. Here: twenty-eight slash zero nine slash two thousand twenty-six. We find them by looking for a slash. This matters a lot: if R reads these as text, a calculation like 'which week is this case in' will break. Problem five."

## [8:00] Step 6: duplicates
**TYPE:** (step-06-duplicates.R)
```r
cat("Fully duplicated rows:", sum(duplicated(raw)), "\n")
cat("Repeated case IDs:   ", sum(duplicated(raw$case_id)), "\n")
```
**SAY:**
"Last, duplicates. The function duplicated marks a row TRUE if it has appeared before. Sum counts the TRUEs. Three fully duplicated rows, and three repeated case IDs. Someone entered the same case twice. If we do not remove them, we count those cases double."

## [8:50] Step 7: write the list
**TYPE:** (step-07-notes.R)
```r
# Problems I noticed:
#   - state names written many ways (capitals, spaces, the word "State")
#   - sex coded as F, female, f, M, male, m
#   - some ages are blank or "unknown", and some are impossible
#   - some dates are day-first
#   - blank outcome and status values
#   - duplicated rows
```
**SAY:**
"Now we write the list down, as a comment in our script. Six problems. This is our to-do list. In the next two lessons, we will fix every item, one at a time, and check the result after each fix."

## [9:50] Wrap-up
**SAY:**
"Recap. We used count to see every value in a column. We found nine spellings of the states, eight codes for sex, missing values, impossible ages, mixed date formats and duplicates. And we wrote them down. Your practice: do the same detective work on a different week, number forty-one, and answer five questions. The ticks will tell you if you found them all. Do the exercise before the next lesson, because the next lesson starts fixing."

---

## After recording
- [ ] On-screen problem list that builds up item by item
- [ ] Zoom on `999`, `150`, `Borno State`
- [ ] Chapter markers: State, Sex, Outcome, Ages, Dates, Duplicates, List
