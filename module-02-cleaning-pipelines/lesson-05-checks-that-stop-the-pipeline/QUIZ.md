# Quiz: Lesson 2.5 (5 questions)

**1. Why collect all problems before stopping?**
- A. It is required by R
- B. So the user sees every problem at once, not one at a time
- C. It is faster
- D. It hides problems

**Answer: B.** Fixing one problem and re-running to meet the next is slow.

**2. What does `if (FALSE) "text"` return inside `c(...)`?**
- A. "text"
- B. NULL, so it adds nothing
- C. An error
- D. FALSE

**Answer: B.** Only the checks that fail add a message.

**3. Why test the guard on a deliberately broken copy?**
- A. To waste time
- B. To prove it really stops bad data
- C. To clean the data
- D. R requires it

**Answer: B.** A guard that never fires may be broken.

**4. What does `invisible(df)` do?**
- A. Hides the data forever
- B. Returns the data without printing it
- C. Deletes it
- D. Nothing

**Answer: B.** So `x <- validate_linelist(x)` works quietly.

**5. The guard says `unknown state: Kanoo`. What should you do?**
- A. Ignore it
- B. Fix the cause (the data or the cleaning code) and run again
- C. Delete the guard
- D. Restart the computer

**Answer: B.** The message is there to tell you what to fix.
