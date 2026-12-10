# Lesson 3.5: Age and sex: RECORDING SCRIPT
**Target length:** 10 minutes of finished video (about 500 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-age-groups/` to `step-03-pyramid/`

## Before you record
- [ ] Load `lesson-04/code/end/` files; restart R; run
- [ ] Expected: 19, 158, 478, 127, 65; median age 26
- [ ] Slide with the five age groups

---

## [0:00] Hook
**SCREEN:** Slide: the five groups.
**SAY:**
"Who gets sick? Age and sex. Ages are numbers; for a report we want groups. Five groups: under five, five to fourteen, fifteen to forty-four, forty-five to sixty-four, and sixty-five and over."

## [1:30] Step 1: cut
**TYPE:** (step-01-age-groups).
**SAY:**
"cut takes the ages and the break points, and the names for the groups. Minus infinity to four is the first group, five to fourteen the next. Each group includes its upper limit. I count the groups: nineteen, a hundred and fifty-eight, four hundred seventy-eight."

## [3:30] Step 2: age by sex
**TYPE:** (step-02-age-sex-table).
**SAY:**
"Count by age group and sex, then pivot wider, so female and male become two columns. values fill zero puts zero where nobody was counted. A total column. And the median age: twenty-six."

## [5:30] A planned mistake
**DO:** `levels(linelist$age_group)`.
**SAY:**
"If I forget the labels and the order, the groups appear as odd text. With cut and labels, R keeps the order. Check by printing the levels."

## [6:30] Step 3: the pyramid
**TYPE:** (step-03-pyramid).
**SAY:**
"Males become negative numbers, so their bars go left. Coord flip turns the chart on its side. Scale y continuous with abs shows positive numbers on both sides. Colours: coral for females, teal for males. Most cases are between fifteen and forty-four."

## [9:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"This pyramid shows who got sick, not who is at greater risk. Next: trends and alerts."
