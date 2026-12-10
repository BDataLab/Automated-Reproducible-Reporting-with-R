# Quiz: Lesson 7.2 (5 questions)

**1. Why must the workflow install R?**
- A. It is faster
- B. The machine starts clean, with nothing on it
- C. GitHub requires it
- D. To use Typst

**Answer: B.** Every run starts from a clean machine.

**2. Where do you list the R packages?**
- A. In `scripts/`
- B. In `packages:` under `setup-r-dependencies`
- C. In the YAML of the report
- D. In `.Rproj`

**Answer: B.** One `any::name` per line.

**3. Why is the first run slower than later ones?**
- A. GitHub is busy
- B. It installs the packages; later runs use the cache
- C. It builds twice
- D. It is not slower

**Answer: B.** The cache keeps the installed packages.

**4. Do you install Typst separately?**
- A. Yes
- B. No: it is built into Quarto
- C. Only for the PDFs
- D. Only on Windows

**Answer: B.** One reason the course uses Typst.

**5. A run fails with `there is no package called stringr`. What do you do?**
- A. Re-run it
- B. Add `any::stringr` to the list
- C. Delete the cache
- D. Change the machine

**Answer: B.** The package works on your laptop but is missing on the clean machine.
