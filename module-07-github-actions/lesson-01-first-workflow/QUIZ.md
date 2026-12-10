# Quiz: Lesson 7.1 (5 questions)

**1. Where does a workflow file live?**
- A. `.github/workflows/`
- B. `workflows/`
- C. `scripts/`
- D. `.github/`

**Answer: A.** The folder and its name are fixed.

**2. What does `runs-on: ubuntu-latest` choose?**
- A. The branch
- B. The kind of machine the job runs on
- C. The R version
- D. The time

**Answer: B.** A Linux computer that GitHub starts for the job.

**3. What does `actions/checkout` do?**
- A. Checks the code for errors
- B. Copies the repository onto the machine
- C. Saves the output
- D. Logs in

**Answer: B.** A fresh machine has none of your files.

**4. What is the difference between `uses:` and `run:`?**
- A. None
- B. `uses:` runs a ready-made action, `run:` runs a command you write
- C. `run:` is slower
- D. `uses:` is only for R

**Answer: B.** A step has one of the two.

**5. What breaks a YAML file most often?**
- A. Capital letters
- B. Wrong indentation, or a tab
- C. Long lines
- D. Comments

**Answer: B.** Two spaces for each level, never tabs.
