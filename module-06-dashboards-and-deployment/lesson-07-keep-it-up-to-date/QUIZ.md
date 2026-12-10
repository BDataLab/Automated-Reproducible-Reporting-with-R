# Quiz: Lesson 6.7 (5 questions)

**1. Why are the reports made first in the script?**
- A. Fashion
- B. The site copies the PDFs and lists the manifest: both must exist
- C. R requires it
- D. To waste time

**Answer: B.** Each step needs the result of the one before.

**2. How does the script get the week?**
- A. `commandArgs(trailingOnly = TRUE)`
- B. `readline()`
- C. A pop-up
- D. From the YAML

**Answer: A.** As in Module 5.

**3. What does exit status 1 mean?**
- A. Success
- B. Something is wrong
- C. One report
- D. One page

**Answer: B.** 0 = fine. Lesson 7 will use it to send an alert.

**4. How does the dashboard know the week?**
- A. `execute_params = list(week_to = week_to)` in `quarto_render()`
- B. It guesses
- C. From the file name
- D. Typed by hand

**Answer: A.** The same parameter idea as Module 5.

**5. What do you do each Monday?**
- A. Rewrite the dashboard
- B. Add the new data file and run one command
- C. Copy the PDFs by hand
- D. Nothing

**Answer: B.** That is the point of automation.
