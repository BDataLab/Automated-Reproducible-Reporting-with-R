# Quiz: Lesson 2.2 (5 questions)

**1. What does `basename("data/raw/linelist_2026-W40.csv")` return?**
- A. The folder
- B. "linelist_2026-W40.csv"
- C. The week
- D. A table

**Answer: B.** `basename()` removes the folder part.

**2. Why add a `source_file` column?**
- A. To make the table bigger
- B. So each row remembers which file it came from
- C. R needs it
- D. To sort the data

**Answer: B.** Essential when you stack many files.

**3. What does `week_file("2026-W36")` return?**
- A. The data of week 36
- B. The path of the W36 raw file
- C. A number
- D. Nothing

**Answer: B.** It builds a path; it does not read the file.

**4. Why separate `week_file()` and `read_raw_week()` instead of one big function?**
- A. R forbids big functions
- B. Each does one job, so each is easy to test and reuse
- C. It is faster
- D. No reason

**Answer: B.** Small functions are easier to understand and test.

**5. Why read every column as text?**
- A. R cannot read numbers
- B. We let the cleaning function convert values, so nothing is changed silently on import
- C. It saves memory
- D. It is required by readr

**Answer: B.** Same idea as Module 1.
