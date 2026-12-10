# Quiz: Lesson 4.5 (5 questions)

**1. Which two files make the Typst template?**
- A. `style.css` and `index.html`
- B. `typst-template.typ` and `typst-show.typ`
- C. `template.docx`
- D. `theme.R`

**Answer: B.** One defines the layout; one passes the YAML values to it.

**2. What does `$title$` do in `typst-show.typ`?**
- A. Prints a dollar sign
- B. Inserts the title from the YAML header
- C. Deletes the title
- D. Makes it bold

**Answer: B.** Quarto replaces it with the value.

**3. Where do you list the template files?**
- A. `template-partials:` under `format: typst:`
- B. In the setup chunk
- C. In `.Rproj`
- D. In `renv.lock`

**Answer: A.** The partials replace parts of Quarto's template.

**4. Page 1 of your PDF is blank. What is a likely cause?**
- A. Quarto is broken
- B. A `set page(...)` placed after content
- C. Missing alt text
- D. Wrong font

**Answer: B.** It forces a page break; move it above the content.

**5. What does `show heading.where(level: 1)` change?**
- A. Only the footer
- B. How every first-level heading looks
- C. The data
- D. The page size

**Answer: B.** A show rule restyles one kind of element.
