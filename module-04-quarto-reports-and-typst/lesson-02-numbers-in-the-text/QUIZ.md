# Quiz: Lesson 4.2 (5 questions)

**1. How do you write the value of `total` into a sentence?**
- A. `{total}`
- B. `` `r total` ``
- C. `$total$`
- D. `<total>`

**Answer: B.** Inline code: backtick, r, space, expression, backtick.

**2. Why not type 847 in the text?**
- A. It is slower
- B. The number will be wrong when the data change
- C. Quarto forbids it
- D. It looks worse

**Answer: B.** A number from code updates itself.

**3. A sentence shows `r top_state` as plain text. What is wrong?**
- A. The data
- B. The inline code is not written correctly (backticks or `r`)
- C. The title
- D. The font

**Answer: B.** Check the backticks and the `r`.

**4. What does `#| results: asis` do?**
- A. Hides the chunk
- B. Treats what the chunk prints as report text
- C. Saves the results
- D. Rounds numbers

**Answer: B.** Needed for bullet lists and raw Typst.

**5. You want 32.55 to show as 32.6. What do you do?**
- A. Type 32.6
- B. `round(x, 1)` in the chunk
- C. Change the font
- D. Use `echo: false`

**Answer: B.** Format in code so it stays correct.
