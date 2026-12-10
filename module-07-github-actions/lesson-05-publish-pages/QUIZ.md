# Quiz: Lesson 7.5 (5 questions)

**1. Why two jobs, build and deploy?**
- A. Style
- B. The site is published only if the build worked
- C. To use two machines for speed
- D. GitHub requires it

**Answer: B.** `needs: build` makes the deploy wait.

**2. What must you set in the repository before the first deploy?**
- A. Settings, Pages, Source: GitHub Actions
- B. A password
- C. A new branch
- D. Nothing

**Answer: A.** Otherwise the deploy cannot find a Pages site.

**3. Which permissions does a Pages deploy need?**
- A. `contents: read`, `pages: write`, `id-token: write`
- B. `write-all`
- C. None
- D. `issues: write`

**Answer: A.** Give only what is needed.

**4. Who can see a GitHub Pages site?**
- A. Only you
- B. Anyone with the address, so publish only what may be public
- C. Only your team
- D. Nobody

**Answer: B.** Our data are simulated: real case data must never go on a public page.

**5. The build job fails. What happens to the deploy job?**
- A. It runs anyway
- B. It is skipped, and the old site stays online
- C. It deletes the site
- D. It repeats the build

**Answer: B.** That is the point of `needs:`.
