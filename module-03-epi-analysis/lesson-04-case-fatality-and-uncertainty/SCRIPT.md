# Lesson 3.4: Case fatality and uncertainty: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-ci-function/` to `step-04-overall/`

## Before you record
- [ ] Load `lesson-03/code/end/` files; restart R; run
- [ ] Expected: Lagos 7.1 (3.5 to 12.7), Enugu 6.5, Borno 2.2, Rivers 2.2 (0.1 to 11.8), Niger 1.2, Kano 0.9 (0 to 4.7); overall 3.7 (2.5 to 5.2)
- [ ] Slide: two states with the same data except the sample size

---

## [0:00] Hook
**SCREEN:** Slide: 1 death vs 10 deaths.
**SAY:**
"Of every hundred cases, how many die? That is the case fatality rate. It sounds simple. But what if Kano has one death and Lagos ten? Are they really different?"

## [1:30] Step 1: the interval
**TYPE:** (step-01-ci-function).
**DO:** Run `cfr_ci(10, 140)`; read it.
**SAY:**
"Deaths divided by cases, times a hundred, is the CFR. But a rate from few deaths is shaky, so we add a confidence interval: a range that probably contains the true value. binom test does it exactly. We return three named numbers: the rate, the lower limit, the upper limit."

## [4:30] Step 2: every state
**TYPE:** (step-02-cfr-table).
**SAY:**
"Group by state, count cases and deaths. Then map2 applies our function to each pair of deaths and cases, and unnest wider turns the three numbers into three columns. Lagos: seven point one, from three point five to twelve point seven."

## [7:00] Step 3: draw it
**TYPE:** (step-03-chart).
**SAY:**
"A point for the estimate, a line for the interval. Look: Lagos and Enugu are higher. But Kano's line runs from zero to four point seven, and Lagos's starts at three point five. They overlap. We cannot say Lagos is truly deadlier. I will not write that in a report."

## [9:00] A planned mistake
**DO:** `cfr_ci(0, 0)`; show the error.
**SAY:**
"What if a state had zero cases? binom test of zero and zero fails. Always check your groups are not empty."

## [10:00] Step 4: everything together
**TYPE:** (step-04-overall).
**SAY:**
"All cases: thirty-one deaths among eight hundred forty-seven: three point seven percent, between two point five and five point two."

## [11:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"Show the interval. Say what you cannot claim. Next: who gets sick? Age and sex."
