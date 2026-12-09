# 09_fig_classification.R
# Input : derived_data/classification_predictions.csv
# Output: figures/classification_accuracy.png

library(dplyr)
library(tidyr)
library(ggplot2)

predictions <- read.csv("derived_data/classification_predictions.csv")

# Accuracy is the proportion of coffees whose country was predicted correctly
accuracy <- predictions %>%
  pivot_longer(c(logistic, forest, network), names_to = "model", values_to = "predicted") %>%
  group_by(inputs, model) %>%
  summarise(accuracy = mean(predicted == country))

# Baseline is the accuracy from always guessing the most common country
taste_rows <- predictions %>% filter(inputs == "Taste")
taste_rows <- predictions %>% filter(inputs == "Taste")
baseline   <- max(table(taste_rows$country)) / nrow(taste_rows)

fig <- ggplot(accuracy, aes(x = accuracy, y = inputs, color = model)) +
  geom_vline(xintercept = baseline, linetype = "dashed") + # dashed line indicates the baseline
  geom_point(size = 3) +
  labs(title = "Fig 4. Classification",
       x = "Accuracy (5-fold cross-validated)", y = NULL) +
  theme_bw()

ggsave("figures/classification_accuracy.png", fig, width = 8, height = 4)
