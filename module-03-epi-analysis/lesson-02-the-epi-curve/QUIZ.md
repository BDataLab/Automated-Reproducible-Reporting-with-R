# Quiz: Lesson 3.2 (5 questions)

**1. What does an epi curve show?**
- A. Deaths by age
- B. Cases over time
- C. Cases by state only
- D. Population

**Answer: B.** It is the first picture of any outbreak.

**2. Which function draws bars whose height is a column in the data?**
- A. geom_point()
- B. geom_col()
- C. geom_line()
- D. facet_wrap()

**Answer: B.** `geom_col()` uses the values; `geom_bar()` counts rows.

**3. What does `facet_wrap(vars(state))` do?**
- A. Removes states
- B. Draws one small chart per state
- C. Colours states
- D. Sorts states

**Answer: B.** Panels let you compare shapes across states.

**4. The all-states curve peaks in W42. What do the state panels add?**
- A. Nothing
- B. Each state peaks at a different time: one curve hides several outbreaks
- C. They are wrong
- D. They show deaths

**Answer: B.** Borno peaked in W40 and Niger is still rising.

**5. Why save the chart with `ggsave()` in a script?**
- A. To make R faster
- B. So the figure exists as a file the report can use, every time the script runs
- C. It is required
- D. To hide it

**Answer: B.** Module 4 puts these figures into the report.
