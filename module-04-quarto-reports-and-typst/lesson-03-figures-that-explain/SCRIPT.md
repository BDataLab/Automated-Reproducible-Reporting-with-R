# Lesson 4.3: Figures that explain: RECORDING SCRIPT
**Target length:** 13 minutes of finished video (about 650 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later and R packages ready; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42 (102), Borno 276 (32.6%), CFR 3.7%
- [ ] The PDF viewer open beside the editor
- [ ] Renders take 5 to 10 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A chart with no caption and no number.
**SAY:** "A chart without a caption is a decoration. A chart with a caption, a number and a sentence that points to it is evidence."

## [1:30] Step 1: a figure
**TYPE:** (step-01-first-figure) chunk with `epi_curve(linelist)`.
**DO:** Render.
**SAY:** "Our function from Module 3 draws the chart. In the report, we only call it. The same chart, no copying and pasting."

## [4:00] Step 2: label, caption, reference
**TYPE:** (step-02-cross-reference).
**DO:** Render; point at Figure 1 in the text.
**SAY:** "Label starting with fig, and a caption. In the text I write at-sign, fig, curve. Quarto writes Figure 1, and makes it a link. If I add a figure before it, the numbers update."

## [6:30] A planned mistake
**DO:** Rename the label to `curve`; render; show `@fig-curve` printed as text and a warning; fix.
**SAY:** "Without the fig prefix, Quarto does not know this is a figure. The reference stays as text. Read the warning at the bottom of the render."

## [8:00] Step 3: more figures
**TYPE:** (step-03-more-figures) four more chunks; set the size.
**SAY:** "Same pattern each time: label, caption, size, and one function call."

## [10:30] Step 4: alt text
**TYPE:** (step-04-alt-text).
**SAY:** "Alt text says what the chart shows, in a sentence: the shape and the main fact. Write it for someone who cannot see it."

## Ending
**SAY:** "That is lesson 4.3. Do the exercise, and check your work with the script."
