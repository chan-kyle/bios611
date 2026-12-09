# 04_pca.R
# Input : derived_data/coffee_clean.csv
# Output: derived_data/pca.csv

library(dplyr)
library(tidyr)

coffee <- read.csv("derived_data/coffee_clean.csv")

scores <- coffee %>% select(aroma:overall)

pca <- prcomp(scores, scale. = TRUE)
summary(pca)
if (sum(pca$rotation[, 1]) < 0) {
  pca$rotation[, 1] <- -pca$rotation[, 1]
}

variance <- summary(pca)$importance["Proportion of Variance", ]

loadings <- data.frame(score = rownames(pca$rotation), pca$rotation) %>%
  pivot_longer(-score, names_to = "component", values_to = "loading") %>%
  mutate(variance_explained = variance[component])

write.csv(loadings, "derived_data/pca.csv", row.names = FALSE)
