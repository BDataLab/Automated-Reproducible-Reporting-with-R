# Module 1 quiz (10 questions)

**1. Why do we never edit the files in `data/raw/`?**
- A. They are read-only for Git
- B. The script produces the clean data, so anyone can reproduce it and start again
- C. They are too big
- D. R cannot save to that folder

**Answer: B.**

**2. What does `here("data", "raw", "linelist_2026-W40.csv")` give you?**
- A. A path built from the project root that works on any computer
- B. The contents of the file
- C. The week number
- D. A copy of the file

**Answer: A.**

**3. What is a commit?**
- A. A saved snapshot of your files with a message
- B. A message to GitHub
- C. A kind of file
- D. A backup of the whole computer

**Answer: A.**

**4. Which data may you push to a public GitHub repository?**
- A. Real patient data, if it has no names
- B. Only simulated or properly anonymised and approved data
- C. Anything, if the repository is private
- D. Anything, as long as you delete it later

**Answer: B.** Deleting later does not remove data from the history.

**5. Why read the data "as text" first?**
- A. So R does not guess types wrongly with messy data
- B. Text is smaller
- C. R cannot read numbers
- D. It is required by Git

**Answer: A.**

**6. Which function shows every different value in a column and how many times it appears?**
- A. `glimpse()`
- B. `count()`
- C. `head()`
- D. `summary()`

**Answer: B.**

**7. You wrote `clean |> mutate(sex = ...)` and nothing changed. What is the most likely mistake?**
- A. R is broken
- B. You did not assign the result: it should be `clean <- clean |> ...`
- C. Sex cannot be changed
- D. You need Git

**Answer: B.**

**8. An age of `999` should become...**
- A. The average age
- B. `NA` (missing)
- C. 99
- D. Zero

**Answer: B.** We do not guess.

**9. What does `stopifnot("unknown state found" = all(clean$state %in% valid_states))` do when it fails?**
- A. Fixes the state
- B. Stops the script with your message
- C. Prints a warning and continues
- D. Deletes the row

**Answer: B.**

**10. `01/09/2026` could be 1 September or 9 January. What is the right action?**
- A. Guess
- B. Ask the data owner and write the answer down
- C. Delete the row
- D. Use today's date

**Answer: B.**
