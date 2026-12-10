# Quiz: Lesson 2.1 (5 questions)

**1. Why put the cleaning code in a function?**
- A. It runs faster
- B. One copy of the logic can be used for every week, and fixed in one place
- C. R requires it
- D. It hides the data

**Answer: B.** You write the logic once and reuse it.

**2. What does `source(here("R", "clean_linelist.R"))` do?**
- A. Cleans the data
- B. Runs the file, so the functions inside it become available
- C. Deletes the file
- D. Opens the file in the editor

**Answer: B.** Sourcing runs the file. A file of functions only defines them.

**3. In `function(raw, max_age = 110)`, what is `110`?**
- A. The number of rows
- B. The default value of `max_age`, used when you do not give one
- C. An error
- D. The week number

**Answer: B.** You can override it: `clean_linelist(raw, max_age = 60)`.

**4. You edit `clean_linelist.R` but the pipeline behaves as before. What is the most likely cause?**
- A. R is broken
- B. You did not run `source()` again
- C. The data changed
- D. The function has no arguments

**Answer: B.** R keeps the old version in memory until you source the file again.

**5. With `max_age = 60` we got 15 missing ages instead of 5. What does this show?**
- A. The function is broken
- B. Ages above the limit become NA, so a stricter limit gives more missing values
- C. The data changed
- D. Nothing

**Answer: B.** The argument changes the behaviour without changing the code.
