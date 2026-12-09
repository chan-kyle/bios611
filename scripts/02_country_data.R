# 02_country_data.R
# Input : derived_data/coffee_clean.csv
# Output: derived_data/country_data.csv

# We need to have country, altitude and processing method recorded for regression and classifications.

library(dplyr)

coffee <- read.csv("derived_data/coffee_clean.csv")

country_data <- coffee %>%
  filter(!is.na(country), !is.na(altitude), !is.na(process))

write.csv(country_data, "derived_data/country_data.csv", row.names = FALSE)
