# Quiz: Lesson 2.4 (5 questions)

**1. Why does `quality_log()` read the RAW table and not the clean one?**
- A. It is faster
- B. It must count the problems before they are fixed
- C. The clean table has no rows
- D. It does not matter

**Answer: B.** After cleaning, the problems are gone, so there is nothing to count.

**2. What does `sum(raw$age_check)` do if `age_check` is TRUE/FALSE?**
- A. Adds ages
- B. Counts how many are TRUE
- C. Removes FALSE
- D. Nothing

**Answer: B.** TRUE counts as 1 and FALSE as 0.

**3. Which file had the most problems?**
- A. W35
- B. W40
- C. W46
- D. W42

**Answer: B.** W40, with 73 problems (W42 follows with 72).

**4. What is the best use of the log for a team?**
- A. Hide it
- B. Show which problems are common, and ask the data source to fix them
- C. Delete duplicates
- D. Make charts

**Answer: B.** Fixing problems at the source helps everyone.

**5. Which problem was the most common in all 12 files?**
- A. Duplicate cases
- B. Sex written in many ways (267 recoded)
- C. Impossible ages
- D. Blank status

**Answer: B.** `sex_recoded` totals 267.
