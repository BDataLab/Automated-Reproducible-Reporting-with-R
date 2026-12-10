# Quiz: Lesson 1.5 (5 questions)

**1. Why inspect the data before cleaning it?**
- A. It is a rule of R
- B. So you fix what is really wrong, not what you imagine is wrong
- C. It makes the data smaller
- D. It is optional

**Answer: B.** A problem list tells you exactly which fixes to write.

**2. What does `count(raw, state)` show?**
- A. The number of rows
- B. Every different value in the `state` column and how many times it appears
- C. The longest state name
- D. The average of the column

**Answer: B.**

**3. In `count(raw, outcome)` you see `<NA>` three times. What does `NA` mean?**
- A. "North America"
- B. A missing value
- C. An error
- D. The value zero

**Answer: B.** The cells were blank in the file. `read_csv` turned them into `NA`.

**4. You find an age of `999`. What is the best treatment?**
- A. Keep it
- B. Delete the whole row
- C. Treat it as impossible and set it to missing (`NA`), do not guess
- D. Replace it with the average age

**Answer: C.** An impossible value becomes missing. Guessing would add false information.

**5. `sum(duplicated(raw))` returns 3. What does that mean?**
- A. There are 3 columns
- B. 3 rows are exact copies of earlier rows
- C. 3 states are repeated
- D. 3 ages are missing

**Answer: B.**
