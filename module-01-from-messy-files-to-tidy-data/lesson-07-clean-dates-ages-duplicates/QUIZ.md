# Quiz: Lesson 1.7 (5 questions)

**1. What does `orders = c("Ymd", "dmY")` do in `parse_date_time()`?**
- A. Sorts the dates
- B. Tries year-month-day first, then day-month-year
- C. Removes dates
- D. Converts dates to text

**Answer: B.**

**2. A colleague sends a file with `03/04/2026`. What should you do?**
- A. Assume it is 4 March
- B. Assume it is 3 April
- C. Ask the data owner which order is used, and write it down
- D. Delete the row

**Answer: C.** A wrong guess moves cases into the wrong week without any error.

**3. What happens to an age of `999` in our cleaning step?**
- A. It stays
- B. It becomes the average age
- C. It becomes `NA` (missing)
- D. The row is deleted

**Answer: C.** We do not guess the real age.

**4. Why does `distinct(case_id, .keep_all = TRUE)` need `.keep_all = TRUE`?**
- A. It makes it faster
- B. Without it you keep only the `case_id` column
- C. It sorts the data
- D. It is optional decoration

**Answer: B.**

**5. `format(report_date, "%G-W%V")` returns `2026-W40` for 5 October 2026. What is it?**
- A. The day of the week
- B. The ISO year and week number
- C. The month
- D. A random label

**Answer: B.**
