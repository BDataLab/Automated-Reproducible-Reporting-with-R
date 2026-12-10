# Lesson 7.8: Module project: tell me when the build fails
**Practice:** 60 to 90 minutes · **No video** · **Check:** `project/check-project.R`

## What you do
The Monday build runs while you sleep. You make a failed build **open an issue** in the repository, with a link to the run, using only the permissions the workflow gives itself. Then you check the workflow file and run its commands on your computer.

Open `project/PROJECT.md` for the brief, the steps, the hints and the marking guide. Try on your own first. The model answer is in `project/solution/`.

## Files
| File | What it is |
|---|---|
| `project/PROJECT.md` | The brief, steps, checklist, hints, marking guide, stretch ideas |
| `project/check-project.R` | Reads the workflow, runs the pre-push script and ticks 9 checks (about 2 minutes) |
| `project/solution/` | A complete working project: the lesson 7.7 files plus the failure notice |

## What you should see
The workflow has `issues: write` and a step with `if: failure()` that runs `gh issue create`. The checker finds no problems, and `scripts/07-preflight.R 2026-W44` ends with `All good: you can push`.

## Not tested here
The check reads the file and runs the commands on your computer. It cannot start a run on GitHub. To see an issue appear, push to a test repository and break the build on purpose.

## Common mistakes
| Problem | Fix |
|---|---|
| `Resource not accessible by integration` on GitHub | `issues: write` is missing from `permissions:` |
| The step never runs | It needs `if: failure()`, and it must come after the step that fails |
| `gh: command not found` on your computer | It is only on GitHub's machines: test on GitHub, not locally |
| The checker reports `injection` | A `${{ }}` is written inside `run:`: move it to `env:` |
| The workflow is "not valid YAML" | A colon followed by a space inside a plain `run:` text (`See the run: ...`) breaks YAML. Avoid the colon, quote the whole line, or use `run: |` |
| The check takes long | It runs the whole build: about 2 minutes |

## Next
You have finished the automation. In Module 8 you put everything together in a capstone.
