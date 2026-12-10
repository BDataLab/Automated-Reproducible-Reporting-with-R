# Quiz: Lesson 3.4 (5 questions)

**1. What is the case fatality rate?**
- A. Deaths / population
- B. Deaths / cases x 100
- C. Cases / deaths
- D. Deaths per week

**Answer: B.** It is the share of cases that die.

**2. Kano has 1 death in 116 cases and its interval is 0 to 4.7. What does the wide interval tell you?**
- A. The data are wrong
- B. The estimate is uncertain because there are very few deaths
- C. Kano is the safest state
- D. Nothing

**Answer: B.** Few events give wide intervals.

**3. Lagos 7.1 (3.5 to 12.7) and Kano 0.9 (0 to 4.7). Can we say Lagos has a higher true CFR?**
- A. Yes, 7.1 is bigger than 0.9
- B. No, the intervals overlap, so the difference may be due to chance
- C. Yes, always
- D. Only for confirmed cases

**Answer: B.** Overlap means we cannot be sure.

**4. What does `unnest_wider(ci)` do?**
- A. Deletes the column
- B. Splits a list column of named vectors into columns
- C. Sorts rows
- D. Adds a row

**Answer: B.** It gives the columns `cfr_pct`, `lower` and `upper`.

**5. What is the overall CFR in the data?**
- A. 0.9%
- B. 3.7% (95% CI 2.5 to 5.2)
- C. 7.1%
- D. 31%

**Answer: B.** 31 deaths among 847 cases.
