# Quiz: Lesson 5.3 (5 questions)

**1. Which function renders a Quarto file from R?**
- A. `quarto_render()`
- B. `render_pdf()`
- C. `knit_all()`
- D. `run_quarto()`

**Answer: A.** From the `quarto` package.

**2. How do you pass a parameter to `quarto_render()`?**
- A. `params = ...`
- B. `execute_params = list(state = "Borno")`
- C. `-P`
- D. `state = "Borno"`

**Answer: B.** A named list, as in `-P name:value`.

**3. What can `output_file` contain?**
- A. A full path
- B. A file name only
- C. A folder
- D. Nothing

**Answer: B.** Quarto saves next to the source; move the file afterwards.

**4. Why put the code in a function?**
- A. R requires it
- B. We will repeat it, and only the state changes
- C. To make it slower
- D. To hide it

**Answer: B.** One name, one place to fix a mistake.

**5. Why does the file name include the week?**
- A. Fashion
- B. The name says what is inside and files sort by week
- C. Quarto needs it
- D. To make the name longer

**Answer: B.** `sitrep_2026-W46_Borno.pdf` needs no explanation.
