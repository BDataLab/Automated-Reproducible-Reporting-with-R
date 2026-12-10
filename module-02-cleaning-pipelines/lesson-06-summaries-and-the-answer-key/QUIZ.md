# Quiz: Lesson 2.6 (5 questions)

**1. What does `summarise(cases = n())` count?**
- A. Columns
- B. Rows in each group
- C. Missing values
- D. Weeks

**Answer: B.** `n()` is the group size.

**2. Why `na.rm = TRUE` in `sum(outcome == "Died", na.rm = TRUE)`?**
- A. Speed
- B. Missing outcomes would otherwise make the sum NA
- C. R requires it
- D. To remove rows

**Answer: B.** Any NA in a sum gives NA unless you remove it.

**3. The key has 63 rows. Why do we filter our summary before comparing?**
- A. To save time
- B. The key covers only 12 weeks, ours may have more
- C. The key is wrong
- D. No reason

**Answer: B.** Compare like with like.

**4. What does `stopifnot("text" = cond)` do when `cond` is FALSE?**
- A. Prints text
- B. Stops with that message
- C. Nothing
- D. Restarts R

**Answer: B.** It is a very short guard.

**5. Where do the saved files go?**
- A. The `data/raw/` folder
- B. The `output/` folder
- C. The `R/` folder
- D. The desktop

**Answer: B.** `output/` holds results; raw data are never touched.
