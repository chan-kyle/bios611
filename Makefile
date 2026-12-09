SHELL := /bin/bash -l

.PHONY: clean all

all: report.md

clean:
	rm -rf derived_data/*
	rm -rf figures/*
	rm -rf report.md

derived_data/coffee_clean.csv:\
  source_data/arabica_data_cleaned.csv\
  scripts/01_clean_data.R
	Rscript scripts/01_clean_data.R

derived_data/country_data.csv:\
  derived_data/coffee_clean.csv\
  scripts/02_country_data.R
	Rscript scripts/02_country_data.R

figures/country_differences.png:\
  derived_data/country_data.csv\
  scripts/03_fig_country_differences.R
	Rscript scripts/03_fig_country_differences.R

derived_data/pca.csv:\
  derived_data/coffee_clean.csv\
  scripts/04_pca.R
	Rscript scripts/04_pca.R

figures/pca.png:\
  derived_data/pca.csv\
  scripts/05_fig_pca.R
	Rscript scripts/05_fig_pca.R

derived_data/regression_effects.csv:\
  derived_data/country_data.csv\
  scripts/06_regression.R
	Rscript scripts/06_regression.R

figures/regression.png:\
  derived_data/regression_effects.csv\
  scripts/07_fig_regression.R
	Rscript scripts/07_fig_regression.R

derived_data/classification_predictions.csv:\
  derived_data/country_data.csv\
  scripts/08_classification.R
	Rscript scripts/08_classification.R

figures/classification_accuracy.png:\
  derived_data/classification_predictions.csv\
  scripts/09_fig_classification.R
	Rscript scripts/09_fig_classification.R

report.md:\
  text/introduction.md\
  text/cleaning.md\
  text/exploration.md\
  text/pca.md\
  text/regression.md\
  text/classification.md\
  figures/country_differences.png\
  figures/pca.png\
  figures/regression.png\
  figures/classification_accuracy.png
	echo "# What does a good coffee mean?" > report.md
	echo "" >> report.md
	echo "## Introduction" >> report.md
	echo "" >> report.md
	cat text/introduction.md >> report.md
	echo "" >> report.md
	echo "## Cleaning the data" >> report.md
	echo "" >> report.md
	cat text/cleaning.md >> report.md
	echo "" >> report.md
	echo "## Exploring the data" >> report.md
	echo "" >> report.md
	echo "![Figure 1](figures/country_differences.png)" >> report.md
	echo "" >> report.md
	cat text/exploration.md >> report.md
	echo "" >> report.md
	echo "## Q1: Are there patterns in how quality scores group together?" >> report.md
	echo "" >> report.md
	echo "![Figure 2](figures/pca.png)" >> report.md
	echo "" >> report.md
	cat text/pca.md >> report.md
	echo "" >> report.md
	echo "## Q2: Do altitude grown and processing method affect the overall coffee quality?" >> report.md
	echo "" >> report.md
	echo "![Figure 3](figures/regression.png)" >> report.md
	echo "" >> report.md
	cat text/regression.md >> report.md
	echo "" >> report.md
	echo "## Q3: Can you classify a coffee's country of origin based on sets of features?" >> report.md
	echo "" >> report.md
	echo "![Figure 4](figures/classification_accuracy.png)" >> report.md
	echo "" >> report.md
	cat text/classification.md >> report.md
	echo "" >> report.md
