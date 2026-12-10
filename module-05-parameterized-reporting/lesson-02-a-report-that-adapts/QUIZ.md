# Quiz: Lesson 5.2 (5 questions)

**1. What does `#| eval: !expr is_all` do?**
- A. Runs the chunk always
- B. Runs the chunk only when `is_all` is TRUE
- C. Hides the chunk
- D. Saves the chunk

**Answer: B.** The chunk is skipped when the expression is FALSE.

**2. Why can a skipped chunk not carry `label: tbl-...`?**
- A. Quarto forbids labels
- B. An empty labelled table stops Quarto's filter
- C. Labels are slow
- D. It can: there is no problem

**Answer: B.** Use a pipe table with `{#tbl-name}` at the end of its caption.

**3. Which sentence is safest in a parameterized report?**
- A. "Cases have fallen since the peak."
- B. "The peak was in week 42 (102 cases); in the latest week there were 9."
- C. "Borno is the worst state."
- D. "No change."

**Answer: B.** A sentence built from the numbers stays true when the parameter changes.

**4. How do you print a Markdown table from a chunk?**
- A. `#| results: asis` and `kable(..., format = "pipe")`
- B. `print(table)`
- C. `cat(table)`
- D. `#| echo: true`

**Answer: A.** `results: asis` passes the Markdown on.

**5. Why make `is_all` once?**
- A. R requires it
- B. Many chunks use it: one flag keeps them in step
- C. To save memory
- D. To hide code

**Answer: B.** A name for the condition, written once.
