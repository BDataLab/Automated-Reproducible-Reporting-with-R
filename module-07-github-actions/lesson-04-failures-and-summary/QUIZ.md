# Quiz: Lesson 7.4 (5 questions)

**1. What makes a step fail on GitHub?**
- A. A warning in the log
- B. A non-zero exit status
- C. A slow command
- D. A long log

**Answer: B.** Zero is success, anything else is failure.

**2. What does `if: always()` do?**
- A. Runs the step only on success
- B. Runs the step even when an earlier step failed
- C. Skips the step
- D. Repeats the step

**Answer: B.** Good for a summary.

**3. How do you put text on the run page?**
- A. `print()`
- B. Append Markdown to `$GITHUB_STEP_SUMMARY`
- C. Email it
- D. Use `message()`

**Answer: B.** `Rscript ... >> "$GITHUB_STEP_SUMMARY"`.

**4. Why `timeout-minutes`?**
- A. To make runs faster
- B. A stuck job would otherwise run for up to 6 hours
- C. GitHub requires it
- D. To save the cache

**Answer: B.** Choose a limit that is a little more than a normal run.

**5. What is an artifact?**
- A. A bug
- B. A file a run keeps, for you to download
- C. A workflow
- D. A cache

**Answer: B.** Use it to keep the manifest of a failed build.
