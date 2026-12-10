# Quiz: Lesson 1.3 (5 questions)

**1. What is a commit?**
- A. Sending files to GitHub
- B. A saved snapshot of your files with a message
- C. A copy of your whole computer
- D. A kind of backup folder

**Answer: B.** A commit records what changed and why. Pushing is a separate step.

**2. Which is the best commit message?**
- A. `update`
- B. `asdf`
- C. `Clean states and sex for week 40`
- D. `final`

**Answer: C.** It says what and why in one line.

**3. Why do we put `output/` in the `.gitignore` file?**
- A. It is secret
- B. Your scripts can rebuild it, so there is no need to track it
- C. Git cannot store folders
- D. GitHub does not allow it

**Answer: B.** Results that scripts can rebuild do not need to be stored.

**4. You deleted a real patient file from your repository after pushing it. Is the data gone?**
- A. Yes, deleting removes it everywhere
- B. No, it is still in the history. Never push real patient data
- C. Yes, if the repository is private
- D. Yes, after 24 hours

**Answer: B.** Git keeps the history, so the file can still be found. Prevention is the only safe approach.

**5. `git push` says "src refspec main does not match any". What happened?**
- A. Your internet is down
- B. You tried to push before making your first commit
- C. GitHub is closed
- D. Your password expired

**Answer: B.** There is nothing to push yet. Commit first.
