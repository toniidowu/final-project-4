# 03_figure.R
# Create line plot of average global polity scores by year (1946-1955)

library(ggplot2)

yearly_avg <- ww2_aftermath %>%
  group_by(year) %>%
  summarise(
    avg_polity = mean(polity2, na.rm = TRUE),
    .groups = "drop"
  )

p <- ggplot(yearly_avg, aes(x = year, y = avg_polity)) +
  geom_line(color = "steelblue", size = 1.2) +
  geom_point(color = "steelblue", size = 3) +
  labs(
    title    = "Average Global Polity Scores (1946-1955)",
    subtitle = "Post-World War II Political Regime Trends",
    x        = "Year",
    y        = "Average Polity Score",
    caption  = "Data source: Polity5 Project, Center for Systemic Peace"
  ) +
  theme_minimal() +
  theme(
    plot.title    = element_text(face = "bold", size = 14),
    plot.subtitle = element_text(size = 11),
    axis.title    = element_text(face = "bold")
  ) +
  scale_x_continuous(breaks = seq(1946, 1955, 1))
