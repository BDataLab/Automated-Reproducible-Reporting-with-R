# Lesson 3.3: Rates, not counts: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-population/` to `step-04-chart/`

## Before you record
- [ ] Load `lesson-02/code/end/` files; restart R; run
- [ ] Expected: incidence Borno 6.6, Enugu 5.6, Niger 2.2, Lagos 1.5, Kano 1.2, Rivers 0.9; ranks as in the README
- [ ] Slide: two stick figures, one in a big crowd and one in a small crowd

---

## [0:00] Hook
**SCREEN:** Slide with the two numbers and a question mark.
**SAY:**
"Lagos has one hundred and forty cases. Niger has eighty-six. Which is worse? Wait: how many people live in each?"

## [1:30] Step 1: population
**TYPE:** (step-01-population).
**SAY:**
"The population file has one row per state. I read it and look at it. Lagos: nine million. Niger: four million."

## [3:00] Step 2: incidence
**TYPE:** (step-02-incidence).
**DO:** Run; read the table aloud.
**SAY:**
"Count the cases per state. Left join adds the population by state. Then cases divided by population, times a hundred thousand. Round to one decimal. And look at the last line: stopifnot no NA population. If a state name does not match, the population is NA, and I want R to stop, not to give a wrong table."

## [5:30] A planned mistake
**DO:** `population$state[1] <- "Bornoo"`; run; show the error; restore.
**SAY:**
"Let me spoil a name: rename Borno to Bornoo in the population table. The join finds no match, the population is NA, and the check stops the script. Good. That is what a check is for."

## [7:00] Step 3: how does the ranking change?
**TYPE:** (step-03-compare-ranks).
**SAY:**
"By cases: Borno, Enugu, Lagos, Kano, Niger, Rivers. By rate: Borno, Enugu, Niger, Lagos, Kano, Rivers. Niger goes from fifth to third. Lagos and Kano slide down. Same data, different message."

## [9:00] Step 4: the chart
**TYPE:** (step-04-chart).
**SAY:**
"A bar chart, sorted by rate. Reorder does the sorting, coord flip lays the bars horizontally. Saved with ggsave."

## [10:30] Recap
**SCREEN:** Recap slide.
**SAY:**
"Counts say where the cases are; rates say where the risk is higher. Next: how many cases die, and how sure are we?"
