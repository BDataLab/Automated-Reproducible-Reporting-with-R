# Quiz: Lesson 3.3 (5 questions)

**1. Why compare states with rates instead of counts?**
- A. Counts are wrong
- B. States differ in population size, so counts alone mislead
- C. Rates are easier to compute
- D. R requires it

**Answer: B.** A bigger population naturally has more cases.

**2. Borno: 276 cases, population 4,171,104. What is its incidence per 100,000?**
- A. 276
- B. 6.6
- C. 66
- D. 0.07

**Answer: B.** 276 / 4,171,104 x 100,000 = 6.6.

**3. Which state moves up most when we rank by rate instead of count?**
- A. Borno
- B. Lagos
- C. Niger (5th to 3rd)
- D. Rivers

**Answer: C.** Niger has a modest count but a small population.

**4. What does `stopifnot(!anyNA(out$population))` protect against?**
- A. Wrong cases
- B. A state that did not match the population table, which would give NA rates
- C. Missing weeks
- D. Duplicates

**Answer: B.** A silent NA would spoil the table.

**5. These rates add up all 12 weeks. What should a report say?**
- A. Nothing
- B. That the rate is cumulative over the period, not weekly
- C. That it is yearly
- D. That it is a CFR

**Answer: B.** Always say the period a rate covers.
