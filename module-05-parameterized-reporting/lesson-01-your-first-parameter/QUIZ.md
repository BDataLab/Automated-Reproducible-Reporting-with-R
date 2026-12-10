# Quiz: Lesson 5.1 (5 questions)

**1. Where do you declare a parameter?**
- A. In the setup chunk
- B. In a `params:` block in the YAML header
- C. In `.Rproj`
- D. In the data file

**Answer: B.** With its name and a default value.

**2. How does the code read the parameter `state`?**
- A. `state`
- B. `params$state`
- C. `$state`
- D. `param(state)`

**Answer: B.** `params$state`, in chunks and in inline code.

**3. How do you render the Borno report from the Terminal?**
- A. `quarto render reports/sitrep.qmd -P state:Borno`
- B. `quarto render Borno`
- C. `quarto state Borno`
- D. `render -state Borno`

**Answer: A.** `-P name:value` sets a parameter.

**4. You render with `-P state:borno`. What happens?**
- A. Quarto fixes the capital
- B. No cases match, because the value must match the data exactly
- C. An error always
- D. The default is used

**Answer: B.** A typo gives an empty or strange report. Lesson 5.6 adds a check.

**5. What does the Render button in RStudio use?**
- A. The last `-P` value
- B. The default values in the YAML
- C. Random values
- D. Nothing

**Answer: B.** To use another value, change the default or render from the Terminal.
