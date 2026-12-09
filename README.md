---
editor_options: 
  markdown: 
    wrap: 72
---

# What does a good coffee mean?

An analysis of arabica coffee rating from Coffee Quality Institute
(`arabica_data_cleaned.csv` available from
github.com/jldbc/coffee-quality-database). Professional reviewers rate
coffee batches on ten aspects (aroma, flavor, acidity, etc) for a total
composite score of 100. Other information such as country of origin,
altitude, processing method and the number of defective beans was
recorded.

Questions: 1. Can the ten quality scores be reduced to a
lower-dimensional space? Are there patterns in how they group together?
(**PCA**) 2. Do altitude grown and processing method affect the overall
coffee quality? (**Regression**) 3. Can you classify a coffee's country
of origin based on sets of features? (**Classification**: multinomial
logistic regression, random forest, neural network)

The final results is **`report.md`**.

## 1. Docker Container Setup

Ensure you have [Docker](https://www.docker.com/get-started/) installed,
and you would run code inside the Docker container.

**Get project:** Clone the repository and move into it:

``` bash
git clone https://github.com/chan-kyle/bios611.git
cd 611_final_project
```

**Build image:**

``` bash
docker build --platform linux/amd64 -t coffee .
```

Run project: start container and run the project with make, removes
container once finishes

``` bash
docker run --rm --platform linux/amd64 -v "$(pwd)":/home/rstudio/project coffee make

```bash
cd ~/project
make
```

## 2. Project Structure

```         
bios611/
├── Dockerfile
├── Makefile
├── README.md
├── source_data/
├── scripts/
├── text/
├── derived_data/
└── figures/
```

I organized this project into a series of **targets** (intermediate
datasets and figures), which is specified in the **Makefile**. Numbered
**R** scripts to produce each target are located in `scripts/`:

-   **Cleaning:** `01` → `derived_data/coffee_clean.csv`, `02` →
    `derived_data/country_data.csv`
-   **Exploratory Data Analysis:** `03` → Figure 1
    (`figures/country_differences.png`)
-   **PCA:** `04` → `derived_data/pca.csv`, `05` → Figure 2
    (`figures/pca.png`)
-   **Regression:** `06` → `derived_data/regression_effects.csv`, `07` →
    Figure 3 (`figures/regression.png`)
-   **Classification:** `08` →
    `derived_data/classification_predictions.csv`, `09` → Figure 4
    (`figures/classification_accuracy.png`)
-   **Final Report:** final figures and conclusions are in `report.md`

## 3. Analysis Results

To look at the final results, run `make`, then open **`report.md`**.
