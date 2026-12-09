I wanted to see if we can classify country of origin based on three sets of features: Taste (6 features), 
Production process: altitude, processing method and bean defect counts, and both sets. I compared performance of multinomial logistic regression,
random forest, and neural network with each sets.
Accuracy is the proportion of coffees whose country was predicted correctly.
Baseline is the accuracy from always guessing the most common country.

Taste reaches only about an accuracy of around 30% across the models, while production process reach 42-52% across the models.
Random forests perform the best. The coffee's country of origin can be classified more accurately with production process rather than its taste qualities.
