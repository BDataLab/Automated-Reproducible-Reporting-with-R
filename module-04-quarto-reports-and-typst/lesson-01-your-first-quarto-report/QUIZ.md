# Quiz: Lesson 4.1 (5 questions)

**1. What is a `.qmd` file?**
- A. A PDF
- B. A plain text file with writing and R code that Quarto turns into a report
- C. A data file
- D. An R package

**Answer: B.** The report is made from it, and can be rebuilt at any time.

**2. What does `format: typst` do?**
- A. Chooses the Typst engine to make a PDF
- B. Installs Typst
- C. Hides the code
- D. Makes a Word file

**Answer: A.** Typst turns the report into a PDF. It comes with Quarto.

**3. Which line starts an R chunk?**
- A. `<r>`
- B. ```` ```{r} ````
- C. `#| r`
- D. `--- r`

**Answer: B.** Three backticks and `{r}`; a line of three backticks ends it.

**4. What does `execute: echo: false` do?**
- A. Stops R
- B. Hides the code in the report, keeping the results
- C. Hides the results
- D. Deletes the chunk

**Answer: B.** A manager sees tables and figures, not code.

**5. Your report says `object 'linelist' not found`. What is the first thing to check?**
- A. Reinstall R
- B. Whether the setup chunk reads the data, and that you render from the project
- C. Change the title
- D. Restart the computer

**Answer: B.** Most render errors are a missing file or a wrong path.
