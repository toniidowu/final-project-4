# 02_table.R
# Create summary statistics table for polity2 scores (1946-1955)

library(knitr)

summary_stats <- ww2_aftermath %>%
  summarise(
    `Number of Countries`    = n_distinct(country),
    `Number of Observations` = n(),
    `Mean Polity Score`      = round(mean(polity2, na.rm = TRUE), 2),
    `Median Polity Score`    = round(median(polity2, na.rm = TRUE), 2),
    `Min Polity Score`       = min(polity2, na.rm = TRUE),
    `Max Polity Score`       = max(polity2, na.rm = TRUE),
    `Standard Deviation`     = round(sd(polity2, na.rm = TRUE), 2)
  )

print(kable(summary_stats,
      caption = "Summary Statistics for Polity2 Scores (1946-1955)"))
