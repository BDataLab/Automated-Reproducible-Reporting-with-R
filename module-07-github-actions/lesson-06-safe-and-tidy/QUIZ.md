# Quiz: Lesson 7.6 (5 questions)

**1. Why use `actions/checkout@v7` and not `@main`?**
- A. It is shorter
- B. A branch can change or be attacked: a version stays the same
- C. GitHub requires it
- D. `@main` does not exist

**Answer: B.** Pin versions.

**2. Where do you keep a password for a workflow?**
- A. In the YAML file
- B. In Settings, Secrets and variables, Actions
- C. In the README
- D. In a comment

**Answer: B.** Then use `${{ secrets.NAME }}`. Better still, use `github.token` when it is enough.

**3. What does `concurrency` do?**
- A. Makes runs faster
- B. Makes runs with the same group wait for each other
- C. Runs jobs at once
- D. Cancels the cache

**Answer: B.** Two publishes never overlap.

**4. Why does the checker look for the key `TRUE`?**
- A. A mistake
- B. YAML reads the key `on` as TRUE
- C. GitHub uses it
- D. R needs it

**Answer: B.** A known trap of YAML 1.1.

**5. A real secret was pushed by mistake. What first?**
- A. Delete the file
- B. Make the secret invalid at the service that issued it
- C. Nothing
- D. Rename the repository

**Answer: B.** The history keeps it, so assume it is known.
