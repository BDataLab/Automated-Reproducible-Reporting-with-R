# Lesson 1.3: Git and GitHub essentials
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Why version control matters (undo, history, collaboration, and later: automation)
- Three words: **repository**, **commit**, **push**
- Make your first commits and see the history
- Tell Git what to ignore with a `.gitignore` file
- Put your project on GitHub
- **Data protection:** what must never go on GitHub

## The three words
| Word | Meaning |
|---|---|
| **Repository** ("repo") | Your project folder, together with its history |
| **Commit** | A saved snapshot of your files, with a message saying what changed and why |
| **Push** | Send your commits to GitHub, so they are backed up and shareable |

## The commands (also in `code/git-commands.md`)
```bash
git config --global user.name "Your Name"        # once per computer
git config --global user.email "you@example.com" # once per computer

git init                 # once per project
git branch -M main
git status               # what changed?
git add .                # choose everything that changed
git commit -m "Add project folders and raw data"
git log --oneline        # the history

git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
git push -u origin main  # the first push; later just: git push
```

## The `.gitignore` file
`code/gitignore-template.txt` lists what Git should **not** track: your `output/` folder (scripts rebuild it), editor housekeeping files, and anything secret.
Save it as `.gitignore` (with the dot) in the project folder.

## Good commit messages
- Say **what** and **why** in one line: `Clean states and sex for week 40`
- Avoid: `update`, `fix`, `stuff`, `asdf`

## Data protection: read this
> **Never push real patient or confidential data to GitHub.** Even in a private repository, data can leak by mistake, and deleting a file later does not remove it from the history.
> Today's data are simulated, so they are safe. For real data you need the data owner's written approval, anonymised data, and usually a private repository or no repository at all.

## Common problems
| Problem | Fix |
|---|---|
| `fatal: not a git repository` | You are not in the project folder, or you have not run `git init` |
| `src refspec main does not match any` | You tried to push before your first commit. Commit first |
| `Author identity unknown` | Run the two `git config --global` lines above |
| Push asks for a password and fails | GitHub no longer accepts passwords. Use the browser sign-in that Git offers, or GitHub Desktop |
| Windows will not let you name a file `.gitignore` | In the "Save as" box, type the name in quotes: `".gitignore"` |

## Prefer buttons to commands?
**GitHub Desktop** (desktop.github.com) does the same job with buttons. The ideas are identical: stage, commit, push.

## Next
Lesson 1.4: import and inspect the data.
