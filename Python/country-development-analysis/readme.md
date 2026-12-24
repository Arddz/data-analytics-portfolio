# Country Development Analysis: Clustering and Preston Curve

## Project Overview

This project explores patterns of socioeconomic and health development across countries using multivariate statistical methods and unsupervised machine learning.

The analysis combines dimensionality reduction, factor analysis, clustering, and statistical testing to identify groups of countries based on their development indicators.

## Objectives

- Explore socioeconomic and health indicators across countries.
- Reduce data dimensionality using Principal Component Analysis (PCA).
- Identify underlying factors using Exploratory Factor Analysis (EFA).
- Group countries using K-Means clustering.
- Classify countries based on the Preston Curve framework.
- Evaluate differences between groups using multivariate statistical methods.

## Dataset

The dataset contains 167 countries and 9 development indicators:

- Child mortality
- Exports
- Health expenditure
- Imports
- Income
- Inflation
- Life expectancy
- Total fertility
- GDP per capita

The original dataset is stored in `data/Country-data.csv`.

**Dataset**

The dataset contains 167 countries and 9 socioeconomic and health indicators:

- Child mortality
- Exports
- Health expenditure
- Imports
- Income
- Inflation
- Life expectancy
- Total fertility
- GDP per capita

**Dataset Source:** 

[Unsupervised Learning on Country Data](https://www.kaggle.com/datasets/rohan0301/unsupervised-learning-on-country-data)

The dataset was obtained from Kaggle and is used for exploratory and multivariate statistical analysis.

**Dataset File:** `data/Country-data.csv`

## Methodology

The project applies the following analytical methods:

1. **Exploratory Data Analysis (EDA)**  
   Examining distributions, descriptive statistics, and relationships between variables.

2. **Data Preprocessing**  
   Applying transformations and standardization before multivariate analysis.

3. **Principal Component Analysis (PCA)**  
   Reducing dimensionality and identifying major directions of variation.

4. **Exploratory Factor Analysis (EFA)**  
   Identifying underlying latent structures among development indicators.

5. **K-Means Clustering**  
   Grouping countries based on their development characteristics.

6. **Preston Curve Classification**  
   Classifying countries into Under, Expected, and Over groups based on life expectancy relative to income.

7. **Multivariate Statistical Analysis**  
   Applying MANOVA, post-hoc comparisons with Holm correction, and discriminant analysis with Leave-One-Out Cross-Validation.

8. **Cluster and Preston Classification Integration**  
   Exploring the association between clustering results and Preston Curve classifications using chi-square analysis and Cramér's V.

## Tools and Libraries

- Python
- NumPy
- Pandas
- Matplotlib
- SciPy
- Scikit-learn
- Jupyter Notebook

## Project Structure

```text
country-development-analysis/
├── data/
│   ├── Country-data.csv
│   └── Hasil_Integrasi_SMT.csv
├── Analisis_SMT_Kelompok_3.ipynb
├── requirements.txt
└── README.md
```

## How to Run

### 1. Clone the repository

```bash
git clone <repository-url>
cd country-development-analysis
```

### 2. Install dependencies

```bash
pip install -r requirements.txt
```

### 3. Run the notebook

Open `Analisis_SMT_Kelompok_3.ipynb` using Jupyter Notebook or VS Code.

The dataset should be placed inside the `data/` directory.

## Output

The integrated analysis dataset is exported as:

`data/Hasil_Integrasi_SMT.csv`

The output contains the original country-level data along with the calculated PCA scores (PC1 and PC2).

## Acknowledgements

This project was developed as part of a university group assignment.

**Contributors:**  
[Insert group members' names]

---

*This project demonstrates the application of multivariate statistical methods and machine learning techniques in exploring international development patterns.*