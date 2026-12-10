# Module 3 cheat sheet

## Time, place, person
```r
count_pct(linelist, epi_week)              # time
count_pct(linelist, state)                 # place
count_pct(linelist, sex)                   # person
```

## Charts
```r
ggplot(data, aes(x = epi_week, y = cases)) +
  geom_col(fill = bdl_teal) +
  labs(title = "...", x = "...", y = "...") +
  theme_minimal(base_size = 12)
ggsave(here("output", "figures", "name.png"), plot, width = 8, height = 4.5, dpi = 150)
```

## Rates
```r
cases / population * 100000                # incidence per 100,000
left_join(population, by = "state")        # add the populations
```

## CFR with uncertainty
```r
ci <- binom.test(deaths, cases)$conf.int   # between 0 and 1
round(ci * 100, 1)
# overlapping intervals: do not claim a difference
```

## Age groups
```r
cut(age, breaks = c(-Inf, 4, 14, 44, 64, Inf), labels = c("0-4", "5-14", "15-44", "45-64", "65+"))
```

## Trends
```r
(cases + lag(cases) + lag(cases, 2)) / 3   # 3-week average
(cases / lag(cases) - 1) * 100             # percent change
```

## Sentences
```r
sprintf("%s reported %d cases (%.1f%%).", state, n, pct)    # %% prints a percent sign
```

## Key numbers (simulated data, W35 to W46)
847 cases · peak W42 (102) · Borno 276 cases, 6.6 per 100,000 · overall CFR 3.7% (2.5 to 5.2) · median age 26 · Niger signal: 28 vs 13 · top LGA Maiduguri 117.
