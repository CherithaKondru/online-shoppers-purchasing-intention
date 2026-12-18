# Online Shopper Purchase Intention Prediction

**R | Classification | Statistical Modeling | E-commerce Analytics**

An analysis of online shopping sessions to understand which browsing behaviors are associated with a completed purchase and to predict purchase intention. This academic project compares logistic regression, random forest, and Bayesian logistic regression, with bootstrap validation and principal component analysis (PCA).

## Project overview

- **Dataset:** 12,330 online shopping sessions, including 1,908 purchase sessions (approximately 15.5%).
- **Target:** `Revenue` — whether a session resulted in a purchase (`TRUE` or `FALSE`).
- **Approach:** Exploratory data analysis, a 70/30 train–test split, predictive modeling, model evaluation, bootstrap resampling, and PCA.
- **Reported results:** Approximately **88% test accuracy** and **0.88 ROC-AUC** for the logistic regression analysis, as documented in the final project report. Accuracy is interpreted alongside ROC-AUC because purchases are the minority class.

## Methods

1. **Exploratory data analysis:** Compare browsing activity, time on product pages, bounce rates, visitor types, and purchase outcomes.
2. **Logistic regression:** Model the probability of a purchase and evaluate predictions with a confusion matrix, accuracy, and ROC-AUC.
3. **Random forest:** Fit a nonlinear classification model and review variable importance.
4. **Bootstrap validation:** Resample the training set to examine the variation in logistic regression accuracy.
5. **Bayesian logistic regression:** Fit an alternative logistic model using `arm::bayesglm`.
6. **Principal component analysis:** Explore the structure of numeric features. PCA is descriptive here; the principal components are not used as predictors in the classification models.

The analysis identifies **PageValues**, **ExitRates**, and product-related browsing activity as informative signals. These findings are **associations**, not proof that changing a website feature will cause higher conversions.

## Repository structure

```text
online-shoppers-purchasing-intention/
├── README.md
├── analysis.R             # R script for the statistical analysis
├── analysis.rmd           # R Markdown source for the full report
├── data/
│   └── online_shoppers_intention.csv
└── reports/
    ├── Final Project Report.pdf
    └── analysis.html       # Rendered R Markdown report
```

## How to run

1. Install **R** and **RStudio**.
2. Install the R packages used by the analysis:

   ```r
   install.packages(c("tidyverse", "pROC", "randomForest", "arm", "rmarkdown"))
   ```

3. Open `analysis.R` in RStudio, then select **Session → Set Working Directory → To Source File Location**. Run the script with **Source**.
4. To generate the report, open `analysis.rmd` and click **Knit → Knit to HTML** in RStudio. Run it from the project root so that `data/online_shoppers_intention.csv` resolves correctly.

Both analysis sources use the dataset path `data/online_shoppers_intention.csv`.

## Reports

- [Rendered HTML report](reports/analysis.html)
- [Final PDF report](reports/Final%20Project%20Report.pdf)

The reports contain model output, plots, explanations, business recommendations, and discussion of limitations.

## Dataset source

Online Shoppers Purchasing Intention Dataset, available via the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/468/online+shoppers+purchasing+intention+dataset) and [Kaggle](https://www.kaggle.com/datasets/henrysue/online-shoppers-intention).

## Limitations

- The data is imbalanced, so accuracy alone can be misleading.
- Observational associations do not establish causality; controlled experiments would be needed to test interventions.
- The results describe this dataset and experimental split and may differ with other samples or modeling choices.

## Authors

**Cheritha Kondru and Sujith Umapathy** — academic team project (April 2026).
