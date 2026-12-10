# Quiz: Lesson 1.4 (4 questions)

**1. Why do we read every column as text with `col_types = cols(.default = col_character())`?**
- A. Text files are smaller
- B. So R does not guess column types wrongly with messy data. We convert carefully later
- C. R cannot read numbers
- D. It makes the script run faster

**Answer: B.** Guessing can silently damage values (for example mixed date formats).

**2. How do you read the pipe `|>` in `raw |> select(state) |> head(5)`?**
- A. "or"
- B. "and then"
- C. "equals"
- D. "greater than"

**Answer: B.** Take `raw`, and then select `state`, and then show the first 5 rows.

**3. `read_csv(here("data", "raw", "linelist_2026-W4.csv"))` fails with "does not exist". What is the most likely cause?**
- A. R is broken
- B. A typo in the file name (W4 instead of W40)
- C. The file is too big
- D. Git is not installed

**Answer: B.** The error message shows the path R tried, so compare it with the real file name.

**4. Why store the week in a variable (`week <- "2026-W40"`)?**
- A. R requires it
- B. So you can clean a different week by changing one line
- C. It makes R faster
- D. It hides the week from others

**Answer: B.** One place to change, instead of searching the whole script.
