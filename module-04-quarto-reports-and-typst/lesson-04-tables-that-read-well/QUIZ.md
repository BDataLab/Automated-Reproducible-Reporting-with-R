# Quiz: Lesson 4.4 (5 questions)

**1. Which function turns a data frame into a report table?**
- A. `ggplot()`
- B. `kable()`
- C. `mutate()`
- D. `print()`

**Answer: B.** From the knitr package.

**2. What does `align = "lrr"` mean?**
- A. Three tables
- B. Left, right, right alignment for three columns
- C. Three colours
- D. Three pages

**Answer: B.** One letter per column.

**3. What must a table label start with?**
- A. `table-`
- B. `tbl-`
- C. `t-`
- D. `@`

**Answer: B.** `tbl-state`, referred to with `@tbl-state`.

**4. Your `col.names` has 4 names for 5 columns. What happens?**
- A. Nothing
- B. The render fails with a length error
- C. The table is shorter
- D. R guesses

**Answer: B.** The number of names must match the columns.

**5. Why write the CFR interval as one text column?**
- A. R requires it
- B. It reads better: one cell, "7.1 (3.5 to 12.7)"
- C. It is faster
- D. kable cannot show numbers

**Answer: B.** Readers want one clear value, with its uncertainty beside it.
