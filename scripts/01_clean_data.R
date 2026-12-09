# 01_clean_data.R
# Input : source_data/arabica_data_cleaned.csv
# Output: derived_data/coffee_clean.csv

library(dplyr)
library(stringr)

coffee <- read.csv("source_data/arabica_data_cleaned.csv", na.strings = c("", "NA"))
coffee <- coffee %>%
  select(country    = Country.of.Origin,
         region     = Region,
         farm       = Farm.Name,
         grader     = In.Country.Partner,
         harvest    = Harvest.Year,
         variety    = Variety,
         process    = Processing.Method,
         aroma      = Aroma,
         flavor     = Flavor,
         aftertaste = Aftertaste,
         acidity    = Acidity,
         body       = Body,
         balance    = Balance,
         uniformity = Uniformity,
         clean_cup  = Clean.Cup,
         sweetness  = Sweetness,
         overall    = Cupper.Points,      # taster's overall impression (one of the 10 scores)
         total      = Total.Cup.Points,   # sum of the 10 scores, out of 100
         moisture   = Moisture,
         defects_1  = Category.One.Defects,
         defects_2  = Category.Two.Defects,
         altitude   = altitude_mean_meters)

# Inspect columns
glimpse(coffee)
summary(coffee)
sapply(coffee, n_distinct)
sum(duplicated(coffee))

# Total score of zero means all features are zero, which is impossible
coffee <- coffee %>% filter(total > 0)

# Highest point on earth is around 8800m altitude, so coffee entries that grows above that should be excluded.
coffee <- coffee %>%
  mutate(altitude = ifelse(altitude > 8800, NA, altitude))

# It is unlikely for coffee to have zero percent moisture, so those entries are excluded.
coffee <- coffee %>%
  mutate(moisture = ifelse(moisture == 0, NA, moisture))

# Standardize time format for harvest years 
coffee <- coffee %>%
  mutate(harvest_year = as.numeric(str_extract(harvest, "20[0-9]{2}")))

# Clean geographic names and fix discrepancies between region and country
coffee <- coffee %>%
  mutate(country = recode(country,
                          "Cote d?Ivoire"                = "Cote d'Ivoire",
                          "Tanzania, United Republic Of" = "Tanzania",
                          "United States (Hawaii)"       = "Hawaii",
                          "United States (Puerto Rico)"  = "Puerto Rico"))
coffee <- coffee %>%
  mutate(country = case_when(
    country == "United States" & region == "antioquia"      ~ "Colombia",
    country == "United States" & grepl("berastagi", region) ~ "Indonesia",
    country == "United States"                              ~ NA_character_,
    TRUE                                                    ~ country))

write.csv(coffee, "derived_data/coffee_clean.csv", row.names = FALSE)
