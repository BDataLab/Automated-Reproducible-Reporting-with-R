# Quiz: Lesson 2.3 (5 questions)

**1. What does `map(files, read_raw_week)` return?**
- A. One big table
- B. A list with one table per file
- C. A number
- D. The file names

**Answer: B.** `map()` always returns a list.

**2. What does `list_rbind()` do?**
- A. Reads files
- B. Stacks the tables in a list into one table
- C. Sorts rows
- D. Removes duplicates

**Answer: B.** `rbind` means stacking rows.

**3. 861 raw rows became 847 clean rows. Why?**
- A. Rows were deleted by mistake
- B. 14 duplicate cases were removed
- C. Missing values
- D. Dates were wrong

**Answer: B.** `distinct(case_id)` keeps one row per case.

**4. `list.files()` returns 0 files. What do you check first?**
- A. The internet
- B. The working folder and the `data/raw` path
- C. The pattern only
- D. Restart the computer

**Answer: B.** `here()` shows the project folder.

**5. Why do we compare the result with the answer key?**
- A. It is required by R
- B. To prove the pipeline is correct, not just that it runs
- C. To make it slower
- D. To save the data

**Answer: B.** A script that runs is not the same as a script that is right.
