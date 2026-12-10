# Lesson 1.6: Clean the missing values, states and sex: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 590 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-missing.R`, `step-02-state.R`, `step-03-sex.R`

## Before you record
- [ ] Load `lesson-05/code/end.R` into `scripts/01-clean.R`; restart R; run so `raw` exists
- [ ] Keep the problem list from lesson 1.5 on a slide
- [ ] Have `?na_if` and `?case_when` ready in case a viewer asks about syntax (do not open unless needed)
- [ ] Expected checks: after the state step, 5 states with counts 62, 21, 7, 10, 1; after the sex step, Female 54 and Male 47

---

## [0:00] Hook and plan
**SCREEN:** The problem list from last time, with items ready to be ticked.
**SAY:**
"Last time we made a problem list. Today we start fixing it. We will tackle the missing values, the state names, and sex. The golden rule is: small steps, and a check after every step. Let us go."

## [0:35] The big rule: never change raw
**SAY:**
"One rule first. We never change raw. We create a new table, called clean, and make every change there. If we make a mistake, raw is untouched, and we simply run the script again."

## [1:05] Step 1: blanks and "unknown" become NA
**TYPE:** (step-01-missing.R)
```r
# 3. CLEAN: one fix per step, check after each step -------------------------
# 3a. Blanks and the word "unknown" become real missing values (NA)
clean <- raw |>
  mutate(across(everything(), ~ str_squish(.x))) |>
  mutate(across(everything(), ~ na_if(.x, ""))) |>
  mutate(across(everything(), ~ na_if(.x, "unknown")))

count(clean, outcome)   # check
```
**SAY:**
"We start clean from raw, and apply three small fixes to every column at once. mutate changes columns. across, everything, means: do this to every column. The tilde dot x is a shortcut that means: for each column, call it dot x, and do this.

First, str_squish removes extra spaces at the start or end of a value. Then na_if of an empty string turns empty text into NA, R's missing value. And the third line turns the word unknown into NA. Why? Because 'unknown' is not an age. It means we do not know. In R, we write 'we do not know' as NA."
**DO:** Run. Then the check: `count(clean, outcome)`. Point at 98 Recovered, 3 NA. Move the "missing values" item to ticked.

## [3:30] Step 2: the state names
**TYPE:** (step-02-state.R)
```r
# 3b. State: remove the word "State", fix capitals
clean <- clean |>
  mutate(state = str_to_title(str_remove(state, "(?i) *state$")))

count(clean, state)
```
**SAY:**
"Now the states. Notice that I write clean arrow clean: I take the table we have, and update it. If I forgot the arrow, R would just print the result and change nothing. A very common beginner mistake.

Read this from the inside out. str_remove removes a pattern from the text. The pattern is in quotes: open bracket, question mark, i, close bracket means: ignore capital letters. Then a space and a star: any number of spaces. Then the word state. Then a dollar sign, which means: at the end of the text. So: remove the word 'state' at the end, however it is written, and any spaces before it. That turns Borno State into Borno. Then str_to_title makes the first letter capital and the rest small. So BORNO and borno both become Borno."
**DO:** Run. Show the count: five states.
**SAY:**
"And here is the check. Five states: Borno, sixty-two, Enugu twenty-one, Kano seven, Lagos ten, Rivers one. Compare with before: nine spellings, now five clean values. Niger does not appear, because there were no Niger cases that week, and that is correct."

## [6:00] A mistake worth showing
**DO:** Delete `clean <-` from the state step so it is just `clean |> mutate(...)`. Run it. Show the result printed in the console, and then `count(clean, state)` showing nothing changed.
**SAY:**
"Let me show you the most common mistake. If I forget the 'clean arrow', R prints a nice result, but the table named clean has not changed. Check: the count still shows the old messy values. So whenever a fix seems to do nothing, check that you assigned the result."
**DO:** Restore `clean <-`; run again.

## [7:00] Step 3: sex
**TYPE:** (step-03-sex.R)
```r
# 3c. Sex: F / female / f -> Female ; M / male / m -> Male
clean <- clean |>
  mutate(sex = case_when(
    str_to_lower(sex) %in% c("f", "female") ~ "Female",
    str_to_lower(sex) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_))

count(clean, sex)
```
**SAY:**
"Now sex. case_when works like a list of if-then rules, checked in order. First, str_to_lower makes everything lower case, so F and f and Female and female all look the same. Percent in percent means: is one of. If it is one of f or female, the answer is Female. If it is one of m or male, the answer is Male. And the last line, TRUE, means: anything else. Anything else becomes NA, because we do not guess.

The check: Female, fifty-four, Male, forty-seven. Eight codes became two. Those add up to a hundred and one, the same number of rows as before, which tells me I did not lose anyone."
**DO:** Run. Tick the items on the problem list: missing values, states, sex.

## [9:30] Wrap-up
**SCREEN:** The problem list with three items ticked, three left (ages, dates, duplicates).
**SAY:**
"Let us recap. We created a clean table from raw. We turned blanks and the word unknown into proper missing values. We fixed the states with str_remove and str_to_title, and sex with case_when. And after every step, we checked. Three problems fixed, three to go: dates, ages and duplicates. That is the next lesson. Your practice: do the same fixes on week thirty-six. The ticks will tell you if the states and sex are right."

---

## After recording
- [ ] Animated tick on the problem list after each step
- [ ] Zoom on the regex when explained; show it broken into parts on screen: `(?i)` · ` *` · `state` · `$`
- [ ] Chapter markers: Missing, State, Mistake, Sex
