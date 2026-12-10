# Quiz: Lesson 4.3 (5 questions)

**1. What must a figure label start with?**
- A. `plot-`
- B. `fig-`
- C. `img-`
- D. `@`

**Answer: B.** `fig-curve`. Without the prefix, Quarto does not number it.

**2. How do you refer to a figure in the text?**
- A. `@fig-curve`
- B. `[fig-curve]`
- C. `{fig-curve}`
- D. `Figure 1`

**Answer: A.** Quarto fills in the number and a link.

**3. What is `fig-alt` for?**
- A. Colour
- B. A description for readers who cannot see the chart
- C. A title
- D. The file name

**Answer: B.** It makes the report accessible.

**4. Which sizes fit several figures on one page?**
- A. `fig-height: 12`
- B. Short and wide, like 7 by 2.8 inches
- C. 0 by 0
- D. Any, Quarto resizes

**Answer: B.** Tall figures push the text to the next page.

**5. You add a new figure before Figure 1. What happens to the numbers?**
- A. You must renumber
- B. Quarto renumbers them
- C. They stay
- D. The render fails

**Answer: B.** Numbers come from the order of figures, not from typing.
