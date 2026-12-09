# 08_classification.R
# Input : derived_data/country_data.csv
# Output: derived_data/classification_predictions.csv

# Classification into country of origin based on three sets of features:
# - Taste: six taste scores
# - Production process: altitude, processing method and bean defect counts
# - Both
# Evaluate performance of three models for each set (multinomial logistic regression, random
# forest, neural network) and use 5-fold cross-validation.

library(dplyr)
library(nnet)
library(randomForest)

set.seed(730564168)

# Need at least 5 coffees per country
country_data <- read.csv("derived_data/country_data.csv") %>%
  group_by(country) %>%
  filter(n() >= 5) %>%
  ungroup() %>%
  mutate(country = factor(country),
         process = factor(process))

# Scale continuous inputs
num_cols <- c("aroma", "flavor", "aftertaste", "acidity", "body", "balance",
              "altitude", "defects_1", "defects_2")
country_data[num_cols] <- scale(country_data[num_cols])

# Split evenly across 5 folds
country_data <- country_data %>%
  group_by(country) %>%
  mutate(fold = sample(rep(1:5, length.out = n()))) %>%
  ungroup()

formulas <- list(
  "Taste"              = country ~ aroma + flavor + aftertaste + acidity + body + balance,
  "Production process" = country ~ altitude + process + defects_1 + defects_2,
  "Both"               = country ~ aroma + flavor + aftertaste + acidity + body + balance +
                                   altitude + process + defects_1 + defects_2)

predictions <- data.frame()

for (inputs in names(formulas)) {
  f <- formulas[[inputs]]

  for (k in 1:5) {
    train <- country_data %>% filter(fold != k)
    test  <- country_data %>% filter(fold == k)

    logistic <- multinom(f, data = train, maxit = 500, trace = FALSE)
    forest   <- randomForest(f, data = train, ntree = 300)
    network  <- nnet(f, data = train, size = 8, decay = 0.05, maxit = 1000, trace = FALSE)

    predictions <- rbind(predictions, data.frame(
      inputs    = inputs,
      country   = test$country,
      logistic  = predict(logistic, test),
      forest    = predict(forest, test),
      network   = predict(network, test, type = "class")))
  }
}

write.csv(predictions, "derived_data/classification_predictions.csv", row.names = FALSE)
