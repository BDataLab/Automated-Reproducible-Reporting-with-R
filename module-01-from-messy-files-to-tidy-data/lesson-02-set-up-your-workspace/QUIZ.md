# Quiz: Lesson 1.2 (4 questions)

**1. Why do we use `here("data", "raw", "file.csv")` instead of a full path like `C:/Users/Ada/Desktop/data.csv`?**
- A. It is shorter to type
- B. It works on every computer, because it builds the path from the project root
- C. It makes R run faster
- D. It is required by Git

**Answer: B.** A full path only works on the computer it was written on.

**2. What does the empty `.here` file do?**
- A. It stores your data
- B. It marks the project root folder
- C. It runs your scripts
- D. Nothing; it can be deleted

**Answer: B.** `here()` looks for it to find the project root.

**3. The set-up check says "expected 12 raw data files, found 0". What is the most likely cause?**
- A. The data files are corrupt
- B. R is too old
- C. You opened the wrong folder (for example the parent of project-template)
- D. Git is not installed

**Answer: C.** Close it and open the project-template folder itself.

**4. Which folder must you NEVER edit by hand?**
- A. `scripts/`
- B. `output/`
- C. `data/raw/`
- D. `R/`

**Answer: C.** Raw data stays exactly as it arrived. Scripts produce clean results from it.
