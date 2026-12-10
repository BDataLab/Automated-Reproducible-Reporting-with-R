# Exercise 7.6: A new rule for the checker
**Time:** 25 minutes · **Files:** `starter.R`, `check.R`

## What to do
Open `starter.R`. The checker in `R/workflow_helpers.R` has rules. Add one more: **every step must have a name**. Write the function `unnamed_steps(path)`: it reads a workflow file and returns one row for each step with no `name`, with the job and the number of the step.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your code and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (with the files from Modules 3, 5 and 6 that the lesson needs).

## What you should see
```
Four ticks: no rows for a good file, two rows for the bad file, the right columns, and the right places.
```

## Hints
<details><summary>Hint 1</summary>

`read_yaml(path)` gives a list. The jobs are in `wf$jobs`; each job has `steps`, a list. A step without a name has `step$name` equal to `NULL`.
</details>

<details><summary>Hint 2</summary>

Loop over `names(wf$jobs)`, then over `seq_along(steps)`. Collect a `data.frame(job = job, step = i)` for each unnamed step and join them with `do.call(rbind, rows)`. If there are none, return an empty `data.frame(job = character(), step = integer())`.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.R`.
</details>

## Stretch (optional)
Add the rule to `check_workflow()` in `R/workflow_helpers.R`, as a new line of `add("name", label, "the step has no name")`.
