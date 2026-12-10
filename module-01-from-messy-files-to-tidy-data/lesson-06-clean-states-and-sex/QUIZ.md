# Quiz: Lesson 1.6 (5 questions)

**1. Why do we create a new table `clean` instead of changing `raw`?**
- A. R does not allow changing a table
- B. So the raw data stays untouched and we can always start again
- C. It uses less memory
- D. It is faster

**Answer: B.**

**2. You write `clean |> mutate(state = str_to_title(state))` without `clean <-`. What happens?**
- A. `clean` is updated
- B. R prints the result, but `clean` is unchanged
- C. An error
- D. `raw` is changed

**Answer: B.** You must assign the result: `clean <- clean |> ...`.

**3. What does `str_remove(state, "(?i) *state$")` do?**
- A. Removes the word "state" at the end, ignoring capitals and extra spaces before it
- B. Removes every letter s
- C. Removes the whole column
- D. Converts text to numbers

**Answer: A.** So `Borno State` becomes `Borno`.

**4. In `case_when()`, what does `TRUE ~ NA_character_` as the last rule mean?**
- A. Everything is true
- B. Anything not matched by an earlier rule becomes missing
- C. Stop the script
- D. Convert to a number

**Answer: B.**

**5. After the sex step you have Female 54 and Male 47, and the table had 101 rows. What does this tell you?**
- A. Nothing
- B. 54 + 47 = 101, so no row was lost or turned into missing
- C. 7 people changed sex
- D. The data are wrong

**Answer: B.** Adding up the counts is a quick check that nothing disappeared.
