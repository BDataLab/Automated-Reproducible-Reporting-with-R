# Quiz: Lesson 6.1 (5 questions)

**1. Which line turns a Quarto file into a dashboard?**
- A. `output: dashboard`
- B. `format: dashboard`
- C. `type: dashboard`
- D. `layout: dashboard`

**Answer: B.** In the YAML header.

**2. What starts a new row in a dashboard?**
- A. `# Title`
- B. `## Row`
- C. `---`
- D. `### Card`

**Answer: B.** A level-2 heading. The cards after it sit side by side.

**3. How do you make a value box?**
- A. A chunk with `#| content: valuebox` whose last line is `list(icon, color, value)`
- B. `valuebox()`
- C. A table with one cell
- D. `print(value)`

**Answer: A.** The `list` tells Quarto the icon, colour and value.

**4. The dashboard is in `site/`. How do you read the data?**
- A. `here("data", ...)` always works
- B. `read_csv("../data/clean/linelist_clean.csv")`
- C. `read_csv("data/clean/...")`
- D. Copy the data into `site/`

**Answer: B.** The file runs from `site/`, so the project is one folder up.

**5. What does `{height=20%}` do?**
- A. Hides the row
- B. Sets how much of the page the row takes
- C. Sets the font size
- D. Sets a 20% discount

**Answer: B.** A row with big numbers needs little height.
