# Quiz: Lesson 2.7 (5 questions)

**1. At the start of the lesson the pipeline stops with `unknown state: Niger-`. What is the cause?**
- A. The guard is broken
- B. The cleaning code removed `State` but not the dash in `Niger-State`
- C. W47 is empty
- D. A package is missing

**Answer: B.** The guard did its job: it found a problem the cleaning code could not handle.

**2. Why fix the cleaning code instead of relaxing the guard?**
- A. The guard is wrong
- B. The cause is in the cleaning, and the guard protects every future week
- C. It is easier
- D. No reason

**Answer: B.** A guard you loosen to make errors go away protects nobody.

**3. When is it better to set rows aside instead of stopping?**
- A. Always
- B. When a few rows are clearly impossible and the rest are fine, and you keep a record
- C. Never
- D. When the data are empty

**Answer: B.** Stopping is for problems that may affect everything.

**4. Why save rejected rows in a file?**
- A. To make the folder bigger
- B. So nothing disappears silently, and someone can investigate
- C. R requires it
- D. To clean the data

**Answer: B.** Always leave a record.

**5. Which of these should STOP the pipeline?**
- A. 2 rows with onset after report date
- B. The `state` column missing entirely
- C. 1 duplicate row
- D. A blank outcome

**Answer: B.** If a whole column is missing, nothing downstream can be trusted.
