# Lesson 1.9: Module project and wrap-up
**Video length:** about 6 minutes · **Project time:** 60 to 90 minutes · **Module quiz:** 10 questions

## In this lesson
- What you built in this module, and what is next
- The **module project**: apply your script to a week you have not cleaned yet, and check it against the **official answer key**
- A short reflection

## The project in one sentence
Change `week` in your `01-clean.R` to `"2026-W41"`, run it, and use `project/check-project.R` to see ticks and crosses.

Full instructions, the checklist and the marking guide are in **`project/PROJECT.md`**.

## What you can do now
- Set up a project with `here()`, and keep raw data untouched
- Track your work with Git and share it on GitHub
- Import messy data as text and inspect it
- Find problems with `count()` and a problem list
- Clean states, sex, dates, ages and duplicates, with a check after every step
- Prove the result with `stopifnot()` checks, and save it

## What is next: Module 2
You have been cleaning **one week at a time**, changing `week` by hand. There are 12 weeks, and next month there will be 13. In **Module 2: Cleaning pipelines** you will:
- wrap your steps in a **function**
- read and clean **all 12 weeks in one run**
- keep a **data-quality log**
- make your checks **stop the whole pipeline** when any week is wrong

## Files
- `project/PROJECT.md`: the brief, checklist and marking guide
- `project/check-project.R`: the self-check against the answer key
- `project/solution.R`: a model solution (open only after you try)
- `QUIZ.md`: the module quiz
