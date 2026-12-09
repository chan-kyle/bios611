# 06_regression.R
# Input : derived_data/country_data.csv
# Output: derived_data/regression_effects.csv

library(dplyr)
library(broom)

country_data <- read.csv("derived_data/country_data.csv") %>%
  mutate(process     = relevel(factor(process), ref = "Washed / Wet"),  # compare each method with washed
         altitude_km = altitude / 1000)                                 # effect per 1,000 m

# country included as a potential confounder
model <- lm(total ~ altitude_km + process + defects_1 + defects_2 + country,
            data = country_data)
summary(model)

effects <- tidy(model, conf.int = TRUE) %>%
  filter(term != "(Intercept)", !grepl("country", term)) %>%
  select(term, estimate, low = conf.low, high = conf.high, p_value = p.value) %>%
  mutate(r_squared = summary(model)$r.squared)

write.csv(effects, "derived_data/regression_effects.csv", row.names = FALSE)
