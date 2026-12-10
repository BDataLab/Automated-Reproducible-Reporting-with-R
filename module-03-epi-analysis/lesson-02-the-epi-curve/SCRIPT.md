# Lesson 3.2: The epi curve: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-first-curve/` to `step-04-mark-the-peak/`

## Before you record
- [ ] Load `lesson-01/code/end/` files; restart R; run so `linelist` exists
- [ ] Expected: peak 2026-W42 (102); Borno W40 (60), Enugu W42 (54), Lagos W43 and W44 (31), Niger W46 (28)
- [ ] Show the Plots pane at a good size

---

## [0:00] Hook
**SCREEN:** Slide: a table of 12 numbers beside the curve.
**SAY:**
"A table of weekly counts is hard to read. A picture is not. The epi curve is the single most important picture in outbreak work: cases over time."

## [1:30] Step 1: the first curve
**TYPE:** (step-01-first-curve) function and `epi_curve(linelist)`.
**DO:** Run; show the plot.
**SAY:**
"ggplot starts a chart. We give it the weekly counts, and say: x is the week, y is the number of cases. geom col draws bars. The labs line adds the words. Theme minimal removes the clutter. And I rotate the week labels, or they collide. Look: the outbreak builds up, peaks around week forty-two, and falls."

## [4:30] Step 2: save it
**TYPE:** (step-02-save-it).
**DO:** Show the file in `output/figures/`.
**SAY:**
"A chart on screen disappears. A chart saved as a file can go into a report. dir.create makes the folder, ggsave writes the picture: width, height, and resolution."

## [6:00] Step 3: one panel per state
**TYPE:** (step-03-by-state).
**DO:** Point at each panel.
**SAY:**
"Our function gets a second argument, by state, default FALSE. When TRUE, we count by week and state, and facet wrap draws one small chart per state. Look at the shapes: Borno first, then Enugu, then Lagos, and Niger is still going up. One curve hid several outbreaks."

## [8:30] A planned mistake
**DO:** Delete `output/figures`; run the save; show the error; fix.
**SAY:**
"Forget the dir.create and ggsave fails with cannot open file. R cannot save into a folder that does not exist. Create it first."

## [9:30] Step 4: mark the peak
**TYPE:** (step-04-mark-the-peak).
**SAY:**
"One more helper, peak week: count per week and pick the biggest. I put it in the chart subtitle, so the picture says it: peak week forty-two, a hundred and two cases."

## [11:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"Curves, saved as files, by state, with the peak marked. But Borno has the most cases partly because it is large? Next: rates, not counts."
