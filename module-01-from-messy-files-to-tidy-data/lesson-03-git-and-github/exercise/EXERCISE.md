# Exercise 1.3: make your first two commits
**Time:** 25 minutes · **Check file:** `check-git.R`

## What to do
Work in your own project folder (the one from lesson 1.2).

1. Set your Git name and email (once per computer).
2. Create `.gitignore` in your project folder from `code/gitignore-template.txt`.
3. Start tracking: `git init`, then `git branch -M main`.
4. **Commit 1:** `git add .` then `git commit -m "Add project folders and raw data"`.
5. Create `notes/my-starting-line.md` with your answers from Exercise 1.1 (or any two lines of text).
6. **Commit 2:** `git add .` then `git commit -m "Add my starting-line notes"`.
7. Run `check-git.R` (copy it into `scripts/` and run it, or open and Source it).
8. **Optional:** create an empty repository on GitHub, add it with `git remote add origin ...`, and `git push -u origin main`.

## What you should see
```
  ✔ this project folder is a Git repository
  ✔ you have at least 2 commits
  ✔ you have a .gitignore file
  ✔ the .gitignore keeps output/ out of Git
  ✔ nothing is left uncommitted
  - GitHub remote found: origin

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

All commands go in the **Terminal**, not the R console. Open it from the editor menu and check it is in your project folder (type `pwd` on Mac/Linux or `cd` on Windows to see where you are).
</details>

<details><summary>Hint 2: "nothing is left uncommitted" is crossed</summary>

Type `git status`. Anything listed in red or green has not been committed. Run `git add .` and `git commit -m "..."` again. Remember that `check-git.R` itself, if you saved it in your project, also needs to be committed.
</details>

<details><summary>Hint 3: the full command list</summary>

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git init
git branch -M main
git add .
git commit -m "Add project folders and raw data"
git add .
git commit -m "Add my starting-line notes"
git log --oneline
```
</details>
