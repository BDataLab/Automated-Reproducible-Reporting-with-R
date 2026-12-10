# Quiz: Lesson 5.6 (5 questions)

**1. Why check the parameters at the start of the report?**
- A. It is fashionable
- B. To fail early with a clear message, before the slow work
- C. Quarto requires it
- D. To hide errors

**Answer: B.** Say what is wrong and what is allowed.

**2. What does `tryCatch(expr, error = function(e) ...)` do?**
- A. Hides all errors forever
- B. Runs `expr`, and runs the function instead of stopping if it fails
- C. Fixes the error
- D. Repeats the code

**Answer: B.** The loop can go on.

**3. What is in a manifest?**
- A. The code
- B. One row per report: file, status, time, error
- C. The data
- D. The template

**Answer: B.** It records what the run did.

**4. A FAILED row has `file = NA`. Why?**
- A. A bug
- B. There is no good file to point to
- C. R rounds
- D. To save space

**Answer: B.** Never point to a file that is not good.

**5. One report fails in the loop. What should happen?**
- A. Nothing is made
- B. The other reports are made, and the failure is recorded
- C. R restarts
- D. The failed report is made empty

**Answer: B.** Fail loudly, finish the rest.
