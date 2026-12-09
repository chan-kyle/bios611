# 07_fig_regression.R
# Input : derived_data/regression_effects.csv
# Output: figures/regression.png

library(ggplot2)

effects <- read.csv("derived_data/regression_effects.csv")

# Effect and 95% CI; the dashed line means no effect
fig <- ggplot(effects, aes(x = estimate, y = term)) +
  geom_vline(xintercept = 0, linetype = "dashed") +
  geom_pointrange(aes(xmin = low, xmax = high)) +
  labs(title = "Fig 3. Effect on Total Score, within country",
       x = "Change in total score (points)", y = NULL) +
  theme_bw()

ggsave("figures/regression.png", fig, width = 8, height = 5)
