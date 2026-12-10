# Quiz: Lesson 4.6 (5 questions)

**1. What does ```` ```{=typst} ```` do?**
- A. Runs R
- B. Sends Typst code straight to the PDF
- C. Hides code
- D. Draws a chart

**Answer: B.** Raw blocks skip Markdown.

**2. Why does the KPI chunk need `results: asis`?**
- A. It is faster
- B. So the Typst code is passed on as code, not shown as text
- C. To round numbers
- D. To hide the chunk

**Answer: B.** Otherwise Quarto prints it as output.

**3. Where must `logo.png` be?**
- A. Anywhere
- B. Next to the template, in `reports/`
- C. In `output/`
- D. On the Desktop

**Answer: B.** Typst finds images relative to the report folder.

**4. How do you make a shaded box with a title?**
- A. `::: {.callout-note title="Key messages"}`
- B. `#box`
- C. `<div>`
- D. `!!!`

**Answer: A.** A fenced div with a callout class.

**5. Why build the KPI boxes from objects like `total`?**
- A. It looks nicer
- B. The boxes update with the data; nothing typed by hand
- C. It is required
- D. It saves memory

**Answer: B.** Every number stays reproducible.
