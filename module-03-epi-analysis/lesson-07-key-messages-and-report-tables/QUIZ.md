# Quiz: Lesson 3.7 (5 questions)

**1. What does `%.1f` do in `sprintf()`?**
- A. Prints a text
- B. Prints a number with one decimal
- C. Prints a whole number
- D. Prints a percent sign

**Answer: B.** `%f` is for decimals; `.1` says one decimal.

**2. How do you print a real percent sign in `sprintf()`?**
- A. %
- B. %%
- C. \%
- D. percent

**Answer: B.** `%%` prints one `%`.

**3. Why generate sentences from the data instead of typing them?**
- A. It looks nicer
- B. They stay correct when the data change, with no retyping
- C. R requires it
- D. It is shorter

**Answer: B.** Typed numbers go stale and get mistyped.

**4. What is saved in `output/tables/`?**
- A. Raw data
- B. The tables of the analysis as CSV files, for the report
- C. Figures
- D. Nothing

**Answer: B.** Module 4 reads them.

**5. The script ends with `Analysis done: 6 figures, 5 tables, 5 key messages`. Why is such a line useful?**
- A. It is not useful
- B. A quick check that everything was produced
- C. It makes R faster
- D. It saves the files

**Answer: B.** If a number is lower, something failed to save.
