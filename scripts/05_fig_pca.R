# 05_fig_pca.R
# Input : derived_data/pca.csv
# Output: figures/pca.png

library(dplyr)
library(tidyr)
library(ggplot2)

loadings <- read.csv("derived_data/pca.csv")

# One row per score, with its loading on PC1 and PC2
arrows <- loadings %>%
  filter(component %in% c("PC1", "PC2")) %>%
  select(score, component, loading) %>%
  pivot_wider(names_from = component, values_from = loading)

# Share of variation explained by PC1 and PC2, for the axis labels
var_pc1 <- round(100 * loadings$variance_explained[loadings$component == "PC1"][1])
var_pc2 <- round(100 * loadings$variance_explained[loadings$component == "PC2"][1])

# Arrows that point almost the same way share one label, placed at one of their tips
arrows <- arrows %>%
  mutate(label = case_when(
    score == "flavor"     ~ "flavor, aftertaste,\nbalance, overall",
    score == "uniformity" ~ "uniformity, clean_cup",
    score %in% c("aftertaste", "balance", "overall", "clean_cup") ~ "",
    TRUE ~ score))

# Each arrow is one score; arrows pointing the same way belong to the same pattern
fig <- ggplot(arrows, aes(x = PC1, y = PC2)) +
  geom_segment(aes(x = 0, y = 0, xend = PC1, yend = PC2), arrow = arrow(length = unit(0.2, "cm"))) +
  geom_text(aes(label = label), hjust = -0.1) +
  coord_equal(xlim = c(0, 0.55)) +   # same scale on both axes, so angles are true
  labs(title = "Fig 2. PCA loadings (first two components)",
       x = paste0("PC1 (", var_pc1, "% of variation)"),
       y = paste0("PC2 (", var_pc2, "% of variation)")) +
  theme_bw()

ggsave("figures/pca.png", fig, width = 6, height = 7.5)
