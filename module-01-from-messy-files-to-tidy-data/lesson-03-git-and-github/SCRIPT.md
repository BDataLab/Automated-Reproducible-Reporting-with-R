# Lesson 1.3: Git and GitHub essentials: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 730 words of narration, plus live typing, running code and pauses) · **Files used:** `code/git-commands.md`, `code/gitignore-template.txt`, `exercise/check-git.R`

## Before you record
- [ ] A **fresh copy** of `project-template` with no `.git` folder, opened in your editor
- [ ] A GitHub account, signed in, with a spare **empty** repository ready to create live (or create it live)
- [ ] Git identity set already, but **plan to show the commands** (use a throwaway name for the demo, or show the commands without your real email on screen: blur it)
- [ ] Terminal open at the bottom of the editor, large font
- [ ] Never show a token, password or email you want private. Blur if needed
- [ ] Practise the browser sign-in once so you know what pops up

---

## [0:00] Hook
**SCREEN:** A file list: `report_v1.R`, `report_v2.R`, `report_final.R`, `report_final_REAL.R`.
**SAY:**
"Have you ever saved a file as 'final', then 'final two', then 'final really'? Then you cannot remember which one is the good one, and what changed. There is a better way, and it has a name: version control. And the tool everyone uses is called Git. In this lesson you will make your first two commits and put your project on GitHub."

## [0:45] What Git does, in plain words
**SCREEN:** A slide with three boxes: Repository · Commit · Push, with one-line meanings.
**SAY:**
"Three words. A repository is your project folder together with its history. A commit is a saved snapshot, with a short message that says what changed and why. And a push sends your commits to GitHub, so they are backed up, and you can share them.

Why does this matter? You can undo mistakes. You can see exactly what changed and when. You can work with other people without overwriting each other. And later in this course, GitHub will run your reports automatically. That only works if your project is on GitHub."

## [1:50] Tell Git who you are
**SCREEN:** The terminal inside the editor.
**SAY:** "Open the terminal. In RStudio it is Tools, Terminal, New Terminal. In Positron it is the terminal panel. Make sure it is in your project folder. First, tell Git who you are. You do this once per computer."
**TYPE:**
```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```
**SAY:** "Use the same email as your GitHub account if you can. Now we are ready."

## [2:40] Start tracking the project
**TYPE:**
```bash
git init
git branch -M main
git status
```
**SCREEN:** The output of `git status`: a long list of untracked files.
**SAY:**
"Git init starts tracking this folder. Git branch, capital M, main, names our main line of work. Git status asks: what is going on? Right now it says: untracked files. Git sees them, but is not recording them yet."

## [3:40] The .gitignore file
**SCREEN:** Open `code/gitignore-template.txt`.
**SAY:**
"Before we commit, one important file. Some files should not be recorded. For example, our output folder: our scripts can rebuild it any time. And above all, never passwords, tokens or real patient data. We tell Git to ignore them in a file called dot gitignore. I have prepared one. Copy its contents, and save it in your project folder with the name dot gitignore, with the dot at the start."
**DO:** Create `.gitignore` with that content. Run `git status` again: `output/` no longer appears.
**SAY:** "On Windows, if the editor will not let you name a file starting with a dot, type the name inside quotes in the Save As box."

## [4:50] Your first commit
**TYPE:**
```bash
git add .
git status
git commit -m "Add project folders and raw data"
git log --oneline
```
**SAY:**
"Git add dot means: include everything that changed. Git status now shows the files in green, ready to be saved. Then git commit with a message. The message says what and why, in one line. Not 'update'. Not 'asdf'. Something your future self will understand. And git log shows the history: one commit, with its message. That is your first snapshot."

## [6:00] Change something, commit again
**DO:** Create `notes/my-starting-line.md` (from Exercise 1.1) with two lines of text.
**TYPE:**
```bash
git status
git add .
git commit -m "Add my starting-line notes"
git log --oneline
```
**SAY:**
"Let us change something. I add a notes file. Git status shows exactly one new file. Add, commit, with a clear message. And now the history has two entries. Each one is a point you can go back to."

## [7:00] Create the GitHub repository
**SCREEN:** github.com, signed in. Click New repository.
**SAY:**
"Now we put this on GitHub. Go to github.com and sign in, or create a free account. Click New repository. Give it a name, for example outbreak-course. Choose Private if you prefer. And this is important: leave it empty. Do not add a README, a gitignore or a licence. Then click Create."
**SCREEN:** The empty repository page showing the commands. Copy the HTTPS URL.

## [8:10] Connect and push
**TYPE:**
```bash
git remote add origin https://github.com/YOUR-USERNAME/outbreak-course.git
git push -u origin main
```
**SCREEN:** The browser sign-in window that Git opens; click Authorize.
**SAY:**
"Git remote add origin connects our folder to the GitHub repository. Git push, dash u, origin main, sends our commits. The first time, a window opens asking you to sign in to GitHub. GitHub does not accept passwords any more; this browser sign-in is the safe way. Authorise it. Refresh the page on GitHub, and there are our files, with our two commit messages. From now on, you only type git push."

## [9:30] The rule about data
**SCREEN:** Slide: "NEVER push real patient or confidential data."
**SAY:**
"Now a rule you must remember. Never push real patient or confidential data to GitHub. Even in a private repository. If it goes up by mistake, deleting the file later does not remove it from the history. Today our data is simulated, so it is safe. For real data, you need the data owner's approval, anonymised data, and a plan. We come back to this in the automation module."

## [10:15] If you prefer buttons
**SCREEN:** GitHub Desktop, showing a change, the commit box and the Push button.
**SAY:**
"If commands feel heavy, GitHub Desktop does the same with buttons. You see your changes, write a message, click Commit, then Push. The ideas are the same, and you can use either."

## [10:50] Wrap-up
**SCREEN:** Checklist: config · init · gitignore · add · commit · push.
**SAY:**
"Let us recap. You told Git who you are, started tracking the project, ignored what should not be tracked, made two commits and pushed to GitHub. Your practice: make the two commits in your own project, then run the check file. It tells you with ticks if the commits are in place. In the next lesson, we finally open the data."

---

## Mistakes to deliberately make and fix on camera (pick one)
- Run `git push` before any commit → "src refspec main does not match any" → commit first
- Forget `git add` → "nothing added to commit"

## After recording
- [ ] Blur anything personal (email, tokens)
- [ ] On-screen text for each command
- [ ] Put `git-commands.md` in the lesson description
