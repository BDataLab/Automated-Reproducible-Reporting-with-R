# Quiz: Lesson 5.4 (5 questions)

**1. Where does the list of states come from?**
- A. Typed by hand
- B. The data: `sort(unique(linelist$state))`
- C. A guess
- D. The YAML

**Answer: B.** A new state in the data gets a report with no edit.

**2. What is the difference between `walk()` and `map()`?**
- A. None
- B. `walk()` throws the results away, `map()` keeps them
- C. `map()` is faster
- D. `walk()` is older

**Answer: B.** Use `walk()` for side effects like saving files.

**3. What does `list_rbind()` do?**
- A. Reads a CSV
- B. Stacks a list of tables into one table
- C. Sorts a list
- D. Deletes rows

**Answer: B.** It turns the list of one-row tables into one table.

**4. Only one PDF is left after the loop. Why?**
- A. R deleted them
- B. The file name does not include the state, so each report overwrote the last
- C. Quarto limit
- D. The loop was too fast

**Answer: B.** The name must include what differs.

**5. Why print messages in a loop?**
- A. R requires it
- B. A silent minute looks like a crash
- C. To fill the screen
- D. To slow it down

**Answer: B.** Say what is happening and how long it took.
