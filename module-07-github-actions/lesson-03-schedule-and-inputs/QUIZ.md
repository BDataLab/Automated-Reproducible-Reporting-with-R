# Quiz: Lesson 7.3 (5 questions)

**1. What does `0 6 * * 1` mean?**
- A. Every day at 06:00
- B. Every Monday at 06:00 UTC
- C. Every 6 minutes
- D. The first of every month

**Answer: B.** Minute 0, hour 6, any day, any month, Monday.

**2. In what time zone are schedules?**
- A. Your computer's
- B. UTC
- C. The repository owner's
- D. Lagos

**Answer: B.** 06:00 UTC is 07:00 in Abuja.

**3. Why put `${{ inputs.week }}` in `env:` and not in `run:`?**
- A. It is faster
- B. In `run:` the text is pasted into the command, so an input could run commands
- C. YAML requires it
- D. It looks nicer

**Answer: B.** Through `env:` the input is only data.

**4. What is `$WEEK` for a scheduled run?**
- A. `null`
- B. Empty, so the script uses the latest week
- C. `2026-W46`
- D. An error

**Answer: B.** No one typed anything: the input is empty.

**5. What does `paths:` do on a push trigger?**
- A. Chooses the machine
- B. Starts the run only when those files change
- C. Sets the output folder
- D. Hides files

**Answer: B.** A change to the README does not start a build.
