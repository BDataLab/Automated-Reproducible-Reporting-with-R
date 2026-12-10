# Lesson 3.6: Trends and alerts: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-weekly-trend/` to `step-04-chart/`

## Before you record
- [ ] Load `lesson-05/code/end/` files; restart R; run
- [ ] Expected: rising weeks W37 to W40; Niger 28 vs 13, ratio 2.2, TRUE; Rivers 2 vs 1, ratio 2.0, FALSE
- [ ] Slide: a noisy line and a smooth line

---

## [0:00] Hook
**SCREEN:** Slide: noisy line and smooth line.
**SAY:**
"Counts jump up and down. A manager wants to know: is it getting worse? Today: a smooth line, a simple rule for rising weeks, and a check on every state."

## [1:30] Step 1: the weekly trend
**TYPE:** (step-01-weekly-trend).
**DO:** Run; point at W42: average 95.7.
**SAY:**
"Weekly cases. Then the three-week average: this week, last week, the week before, divided by three. lag gives the previous value. And the percent change from last week. The first rows are NA, because there is no previous week. Fine."

## [4:00] Step 2: rising weeks
**TYPE:** (step-02-flag-rising).
**SAY:**
"A simple rule: rising means cases went up two weeks in a row. Cases bigger than last week, and last week bigger than the week before. Coalesce turns the NA at the start into FALSE. Weeks thirty-seven to forty are rising. After the peak, no more."

## [6:00] Step 3: each state, latest week
**TYPE:** (step-03-state-signal).
**DO:** Point at Niger; then at Rivers: ratio 2.0 but 2 cases.
**SAY:**
"The national curve is falling. But states can differ. For each state: cases in the latest week, and the average of the four weeks before. The ratio of the two. Signal if the ratio is one and a half or more, and at least five cases. Niger: twenty-eight against thirteen. The only signal."

## [8:30] A planned mistake
**DO:** `latest_week_signal(linelist, min_cases = 0)`; show Rivers TRUE; restore.
**SAY:**
"Set the minimum cases to zero. Now Rivers is flagged too, on two cases. That is noise. A signal is a prompt to look, not a conclusion, and tiny counts make big ratios."

## [9:30] Step 4: the chart
**TYPE:** (step-04-chart).
**SAY:**
"Bars for the weekly cases, a coral line for the three-week average. na rm, because the first two points are missing."

## [11:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"A smooth line, a simple rule, a state check. A signal means: go and look. Next: turning all this into sentences and tables for the report."
