# 03_fig_country_differences.R
# Input : derived_data/country_data.csv
# Output: figures/country_differences.png

# EDA: visualize whether countries differ in score and in altitude

library(dplyr)
library(tidyr)
library(ggplot2)

country_data <- read.csv("derived_data/country_data.csv")

# Order countries from lowest to highest median altitude
country_order <- country_data %>%
  group_by(country) %>%
  summarise(median_altitude = median(altitude)) %>%
  arrange(median_altitude) %>%
  pull(country)

plot_data <- country_data %>%
  select(country, total, altitude) %>%
  pivot_longer(c(total, altitude), names_to = "measure", values_to = "value") %>%
  mutate(measure = ifelse(measure == "total", "Total cup score", "Altitude (m)"),
         measure = factor(measure, levels = c("Total cup score", "Altitude (m)")),
         country = factor(country, levels = country_order))

fig <- ggplot(plot_data, aes(x = value, y = country)) +
  geom_boxplot() +
  facet_wrap(~ measure, scales = "free_x") +
  labs(title = "Fig 1. Country Differences",
       x = NULL) +
  theme_bw()

ggsave("figures/country_differences.png", fig, width = 9, height = 7)
