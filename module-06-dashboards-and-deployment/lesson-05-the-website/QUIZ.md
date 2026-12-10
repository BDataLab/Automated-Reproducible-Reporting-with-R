# Quiz: Lesson 6.5 (5 questions)

**1. What makes `site/` a website project?**
- A. A file `_quarto.yml` with `type: website`
- B. The name `site`
- C. An `index.html`
- D. A `.Rproj` file

**Answer: A.** The project file lists the settings.

**2. Where do the finished pages go with `output-dir: ../docs`?**
- A. `site/docs/`
- B. `docs/` in the project folder
- C. The desktop
- D. The `output/` folder

**Answer: B.** `../` means one level up from `site/`.

**3. Which command builds the whole site?**
- A. `quarto render site`
- B. `quarto site`
- C. `quarto build`
- D. `quarto publish`

**Answer: A.** It renders every page in the folder.

**4. Does the dashboard have the website navbar?**
- A. Yes, always
- B. No: it has its own top bar, and `nav-buttons` for links
- C. Only on phones
- D. Only when published

**Answer: B.** A dashboard is laid out in its own way.

**5. Why a footer that says SIMULATED DATA?**
- A. Decoration
- B. Every page must carry the warning, even when shared alone
- C. Quarto needs it
- D. To fill space

**Answer: B.** A page can travel without the rest of the site.
