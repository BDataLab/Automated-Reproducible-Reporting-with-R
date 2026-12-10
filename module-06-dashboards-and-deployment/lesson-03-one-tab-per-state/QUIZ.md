# Quiz: Lesson 6.3 (5 questions)

**1. What does `#| results: asis` do in the loop chunk?**
- A. Hides the output
- B. Lets the code print Markdown that Quarto reads as headings
- C. Runs the chunk twice
- D. Saves the output

**Answer: B.** Without it the headings are shown as code output.

**2. Which heading makes a tab inside a `{.tabset}` row?**
- A. `# `
- B. `## `
- C. `### `
- D. `#### `

**Answer: C.** A level-3 heading makes one card, shown as a tab.

**3. Why `print(epi_curve(one))` inside the loop?**
- A. Style
- B. A chart inside a loop is not shown unless it is printed
- C. To save it
- D. It is faster

**Answer: B.** Auto-printing works only for the last value of a chunk.

**4. A new state appears in the data. What do you edit?**
- A. Add a chunk for it
- B. Nothing: the loop makes a tab for it
- C. The YAML
- D. The loop, to add its name

**Answer: B.** The states come from the data.

**5. How do you render the dashboard as of 2026-W40?**
- A. `quarto render site -P week_to:2026-W40`
- B. `quarto render week40`
- C. Edit the CSV
- D. Not possible

**Answer: A.** A parameter, as in Module 5.
