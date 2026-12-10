# Quiz: Lesson 5.7 (5 questions)

**1. What does `commandArgs(trailingOnly = TRUE)` return?**
- A. The R version
- B. What you typed after the file name
- C. The file name
- D. The data

**Answer: B.** A vector of text.

**2. When is `commandArgs()` empty?**
- A. Never
- B. When you run the file in RStudio without `Rscript` arguments
- C. Always on Windows
- D. After a loop

**Answer: B.** Arguments only exist when you pass them on the command line.

**3. What does exit status 0 mean?**
- A. Failure
- B. Success
- C. Nothing
- D. A warning

**Answer: B.** Anything else means something failed.

**4. Why does the exit status matter?**
- A. It does not
- B. A schedule or GitHub Actions uses it to know whether the job worked
- C. R needs it
- D. It speeds up the script

**Answer: B.** Automation reads it.

**5. The week is `2026-W99`. What should the script do?**
- A. Make seven reports
- B. Report 7 failed and exit with status 1
- C. Stop silently
- D. Make an empty report

**Answer: B.** Fail honestly.
