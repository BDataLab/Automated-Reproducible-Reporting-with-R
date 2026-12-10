# Quiz: Lesson 3.5 (5 questions)

**1. With `breaks = c(-Inf, 4, 14, 44, 64, Inf)`, in which group is age 5?**
- A. 0-4
- B. 5-14
- C. 15-44
- D. 65+

**Answer: B.** Each group includes its upper limit: 0-4 ends at 4, so 5 starts 5-14.

**2. Which age group has the most cases?**
- A. 0-4
- B. 5-14
- C. 15-44
- D. 65+

**Answer: C.** 478 cases (56%).

**3. Why do we make the male counts negative in a pyramid?**
- A. They are fewer
- B. To draw them on the left side of the zero line
- C. To hide them
- D. It is required by ggplot

**Answer: B.** Then `abs` labels make them look positive.

**4. What does a pyramid of cases NOT tell you?**
- A. Who got sick
- B. How many people of each age live there, so we cannot tell the risk by age
- C. The sex ratio
- D. The age groups

**Answer: B.** For risk you would need population by age group.

**5. What is the median age of the cases?**
- A. 12
- B. 26
- C. 31
- D. 45

**Answer: B.** The median is 26 years (the mean is 31).
