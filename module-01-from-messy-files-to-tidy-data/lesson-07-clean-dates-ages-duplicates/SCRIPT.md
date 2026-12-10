# Lesson 1.7: Clean the dates, ages and duplicates: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-dates.R` to `step-04-epi-week.R`

## Before you record
- [ ] Load `lesson-06/code/end.R` into `scripts/01-clean.R`; restart R; run it so `clean` exists
- [ ] The problem list on a slide, with states, sex and missing values already ticked
- [ ] Know the numbers: date range `2026-09-28` to `2026-10-04`; age summary min 5, median 28, max 88, 6 missing; 98 rows after duplicates; epi_week `2026-W40` for all 98

---

## [0:00] Hook
**SCREEN:** The problem list with three items still open: dates, ages, duplicates.
**SAY:**
"Three problems left. Dates, ages and duplicates. By the end of this lesson, the problem list will be empty, and you will have a clean table. Let us go."

## [0:30] Step 1: dates
**TYPE:** (step-01-dates.R)
```r
# 3d. Dates: accept both 2026-09-29 and 29/09/2026
clean <- clean |>
  mutate(across(c(report_date, onset_date),
                ~ as_date(parse_date_time(.x, orders = c("Ymd", "dmY")))))

range(clean$report_date)
```
**SAY:**
"Dates first. We have two formats: year first, with dashes, and day first, with slashes. parse_date_time is a function from lubridate that tries formats for us. We give it a list of orders to try: capital Y, m, d means year, month, day. Lower d, m, capital Y means day, month, year. It tries the first, and if that does not fit, it tries the next. as_date turns the result into a plain date. And across, c of report date and onset date, applies it to both columns.

The check: range shows the earliest and latest date. The twenty-eighth of September to the fourth of October. Seven days. That is exactly one reporting week, which is a good sign."

## [3:00] The ambiguity warning
**SCREEN:** A slide: "01/09/2026: 1 September, or 9 January?"
**SAY:**
"And now a warning. What does zero one slash zero nine slash two thousand twenty-six mean? The first of September, or the ninth of January? Only the data owner knows. Here, we agreed with them that slashes are day first. In your real work, you must ask, and write the answer down. Never assume. A wrong guess here silently moves cases into the wrong week."

## [4:00] Step 2: age
**TYPE:** (step-02-age.R)
```r
# 3e. Age: a number; impossible values become missing
clean <- clean |>
  mutate(age = suppressWarnings(as.numeric(age)),
         age = if_else(age < 0 | age > 110, NA_real_, age))

summary(clean$age)
```
**SAY:**
"Ages. First, as.numeric turns the text into numbers. Anything that is not a number, like the word unknown, which we already made NA, stays NA. suppressWarnings hides the warning, because we expect it.

Second, if_else. It is a single if-then rule: if age is below zero, or above one hundred ten, then NA, otherwise keep the age. NA underscore real means a missing number. So the nine nine nine and the one fifty both become missing. We do not guess what the real age was.

The check: summary. Smallest age five, middle twenty-eight, largest eighty-eight. No nine nine nine. And six missing. Where do six come from? Three blanks, one unknown, and two impossible values. All of them honest missing values."

## [6:30] Step 3: duplicates
**TYPE:** (step-03-duplicates.R)
```r
# 3f. Duplicates: keep one row per case
clean <- clean |>
  distinct(case_id, .keep_all = TRUE)

cat("Rows after removing duplicates:", nrow(clean), "\n")
```
**SAY:**
"Duplicates. distinct keeps one row for each case ID. And dot keep all equals TRUE is important: it keeps all the other columns. Without it, you would be left with only the case ID column. Run it. A hundred and one rows become ninety-eight. We removed the three double entries."
**DO:** Remove `.keep_all = TRUE` and run: show the table collapsing to one column. Restore.
**SAY:** "See what happens without it. Only one column left. Put it back."

## [8:00] Step 4: the reporting week
**TYPE:** (step-04-epi-week.R)
```r
# 3g. A new column: the reporting week
clean <- clean |>
  mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)

count(clean, epi_week)
```
**SAY:**
"One last step: a week column. Managers think in weeks, so we add one. format turns a date into text using a pattern. Percent capital G is the year of the ISO week, a dash, a capital W, and percent capital V is the week number. For the fifth of October, we get twenty twenty-six W forty. dot before equals report date puts the new column next to the date, just so it is easy to find.

Count it. All ninety-eight rows are in twenty twenty-six W forty. Every case belongs to the week we cleaned."

## [10:00] The finished problem list
**SCREEN:** The problem list: every item ticked.
**SAY:**
"Look at that. Every problem on our list is fixed. Let me glimpse the clean table. State, five clean values. Sex, two. Dates are real dates. Age is a number. And one row per case. Compare it with the raw table we started with."
**DO:** Run `glimpse(clean)` next to `glimpse(raw)`.

## [10:45] Wrap-up
**SAY:**
"Recap. We parsed two date formats, turned ages into numbers and impossible ages into missing values, removed duplicates, and added a reporting week. Your practice: finish cleaning week forty-one, which has its own surprises. Four steps, and the ticks tell you how you did. In the next lesson, we prove our data is clean with automatic checks, save the result, and commit our work."

---

## After recording
- [ ] On-screen text for each format letter: Y = year, m = month, d = day
- [ ] Zoom on the range output and the summary
- [ ] Chapter markers: Dates, Ambiguity, Age, Duplicates, Week, Result
