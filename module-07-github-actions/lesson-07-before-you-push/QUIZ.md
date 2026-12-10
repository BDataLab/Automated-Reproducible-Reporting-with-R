# Quiz: Lesson 7.7 (5 questions)

**1. What is a dry run?**
- A. A run with no data
- B. Doing the work on your own computer before pushing
- C. A failed run
- D. A scheduled run

**Answer: B.** A failure costs seconds, not a push.

**2. What can the preflight NOT test?**
- A. The checker
- B. The permissions and settings on GitHub
- C. The build
- D. The summary

**Answer: B.** Those only show on GitHub.

**3. The preflight passes, but GitHub fails with `cannot open file`. What is the likely cause?**
- A. GitHub is down
- B. The file is not committed
- C. The week is wrong
- D. A cron error

**Answer: B.** Run `git status`.

**4. Why do file names with capital letters matter on GitHub?**
- A. They do not
- B. Linux treats `Data.csv` and `data.csv` as different files
- C. GitHub renames them
- D. Only for R

**Answer: B.** Windows ignores the case, Linux does not.

**5. Where do you look first in a failed run?**
- A. The README
- B. The last lines of the log of the red step
- C. The first step
- D. The cache

**Answer: B.** The real error is almost always there.
