# Quiz: Lesson 2.8 (5 questions)

**1. What does the pipeline do when it finds an unknown state in the clean data?**
- A. Ignores it
- B. Stops with a clear message
- C. Deletes the row
- D. Renames it

**Answer: B.** `validate_linelist()` stops the pipeline.

**2. Where do the rejected rows go?**
- A. They are deleted
- B. `output/rejected_rows.csv`
- C. The log
- D. The answer key

**Answer: B.** Nothing disappears silently.

**3. Why is `check-project.R` useful?**
- A. It makes the code faster
- B. It checks your results against known answers
- C. It writes your reflection
- D. It commits your work

**Answer: B.** It tells you objectively whether you are done.

**4. How many clean cases should the final pipeline produce?**
- A. 847
- B. 898
- C. 861
- D. 915

**Answer: B.** 847 from the 12 key weeks plus 51 clean cases from week 47.

**5. Which is the best commit message?**
- A. update
- B. Add lga_blank to the quality log and an epi_week check
- C. final
- D. asdf

**Answer: B.** A good message says what changed and why.
