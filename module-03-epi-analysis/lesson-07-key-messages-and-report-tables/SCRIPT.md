# Lesson 3.7: Key messages and report tables: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-key-messages/` to `step-03-save-messages/`

## Before you record
- [ ] Load `lesson-06/code/end/` files; restart R; run
- [ ] Expected: 5 sentences exactly as in the README; `Analysis done: 6 figures, 5 tables, 5 key messages`
- [ ] Empty `output/tables`

---

## [0:00] Hook
**SCREEN:** Slide: a sentence with the numbers highlighted.
**SAY:**
"You have charts and tables. In the report you will write: Borno reported two hundred and seventy-six cases. Where does that number come from? If you type it by hand, one day it will be wrong. Today: sentences that write themselves."

## [1:30] Step 1: key messages
**TYPE:** (step-01-key-messages).
**DO:** Run; read the five sentences.
**SAY:**
"sprintf is a template. Percent s is a piece of text, percent d is a whole number, percent dot one f is a number with one decimal. Two percent signs print one percent sign. We fill them from the data: the top state, its count, the total. The function returns five sentences: the size of the outbreak, the state with most cases, the highest incidence, the case fatality with its interval, the peak week."

## [5:30] Step 2: save the tables
**TYPE:** (step-02-save-tables).
**SAY:**
"Every table we made, saved as a CSV in output slash tables: the weekly trend, incidence, case fatality, age and sex, and the state signals. Module four will read these files."

## [7:00] A planned mistake
**DO:** `sprintf("%d", 3.5)`; show the error.
**SAY:**
"Use percent d with a decimal number, and sprintf complains. Percent d is for whole numbers only. Use percent dot one f for decimals."

## [8:00] Step 3: save the messages
**TYPE:** (step-03-save-messages).
**DO:** Show `output/` in the Files pane.
**SAY:**
"The messages go into a text file. And the last lines count what we produced: six figures, five tables, five messages. If I see a smaller number, something did not save."

## [10:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"Numbers that write their own sentences. That is the bridge to the report. Next: the module project."
