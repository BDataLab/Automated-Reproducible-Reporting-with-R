# Git commands for lesson 3

Run these in the **Terminal** (in RStudio: Tools > Terminal > New Terminal; in Positron: Terminal panel),
with the terminal open in your project folder.

## Once per computer: tell Git who you are
```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

## Once per project: start tracking
```bash
git init
git branch -M main
```

## Every time: save a snapshot (a commit)
```bash
git status                       # what changed?
git add .                        # choose everything that changed
git commit -m "Add project folders and raw data"
git log --oneline                # the history
```

## Send it to GitHub (after you create an EMPTY repository on github.com)
```bash
git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
git push -u origin main          # the first push
git push                         # every push after that
```

## Good commit messages
- Say WHAT and WHY in one line: `Clean states and sex for week 40`
- Not: `update`, `fix`, `stuff`
