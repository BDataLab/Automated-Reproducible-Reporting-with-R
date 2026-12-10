# Quiz: Lesson 3.6 (5 questions)

**1. What does `lag(cases)` return?**
- A. The next value
- B. The previous value in the column
- C. The average
- D. The largest

**Answer: B.** `lag()` shifts the column down by one.

**2. Why are the first two values of the 3-week average `NA`?**
- A. A bug
- B. There are not three weeks of data yet
- C. They are zero
- D. They are hidden

**Answer: B.** The average needs three values.

**3. Which weeks are flagged as rising?**
- A. W35 to W37
- B. W37 to W40
- C. W42 only
- D. None

**Answer: B.** Cases went up two weeks in a row in W37, W38, W39 and W40.

**4. Why does Rivers (2 cases against an average of 1) not get a signal?**
- A. It is a mistake
- B. The rule needs at least 5 cases in the latest week
- C. Rivers is small
- D. The ratio is below 1.5

**Answer: B.** `min_cases = 5` protects against flagging noise.

**5. Which state shows a real signal in the latest week?**
- A. Borno
- B. Niger (28 cases against 13)
- C. Kano
- D. Lagos

**Answer: B.** Niger is the only state flagged.
