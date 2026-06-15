# Employee Attrition Prediction

End-to-end data science project to predict employee attrition using the IBM HR Analytics dataset (1,470 records). Includes SQL-based ETL and exploratory analysis, Python-based EDA with visualisations, and machine learning models to identify key drivers of attrition.

## Tech Stack

- **Python** — Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn
- **SQL** — SQLite, DB Browser for SQLite
- **Tools** — Jupyter Notebook, VS Code

## Project Structure
EMPLOYEE ATTRITION/
├── data/
│   ├── attrition.db
│   └── WA_Fn-UseC_-HR-Employee-Attrition.csv
├── notebooks/
│   └── attrition_analysis.ipynb
├── outputs/
│   ├── plot_attrition_by_overtime.png
│   ├── plot_attrition_distribution.png
│   ├── plot_feature_importance_DT.png
│   └── plot_monthlyincome_boxplot.png
├── sql/
│   └── analysis_queries.sql
├── src/
│   └── etl.py
└── README.md

## Dataset

- **Source:** IBM HR Analytics Employee Attrition Dataset (via Kaggle)
- **Size:** 1,470 employee records, 35 columns
- **Target variable:** Attrition (Yes/No) — 16% attrition rate (237 leavers, 1233 stayers)

## Process

### 1. ETL
- Loaded raw CSV into a SQLite database using Pandas and sqlite3
- Dropped 3 zero-variance columns: `Over18`, `StandardHours`, `EmployeeCount`

### 2. SQL Exploratory Analysis
- Queried attrition rates by department, overtime status, income, tenure and job satisfaction
- Identified Sales as the highest attrition department (20.63%)
- Found overtime employees leave at 3x the rate of non-overtime employees (30.5% vs 10.4%)

### 3. Python EDA
- Visualised attrition distribution, income boxplots, overtime countplots and job satisfaction breakdown
- Confirmed SQL findings visually
- Generated correlation heatmap — identified strong correlations between JobLevel/MonthlyIncome, YearsAtCompany/YearsWithCurrManager, Age/TotalWorkingYears

### 4. Preprocessing
- Binary encoded: `Attrition`, `Gender`, `OverTime`
- One-hot encoded: `BusinessTravel`, `Department`, `EducationField`, `JobRole`, `MaritalStatus`
- 80/20 train/test split (1,176 training, 294 test records)
- Applied StandardScaler for feature scaling

### 5. Modelling
- Built Logistic Regression and Decision Tree classifiers
- Evaluated using accuracy, confusion matrix, precision, recall and F1-score

## Results

| Model | Accuracy | Leavers Caught (Recall) |
|-------|----------|--------------------------|
| Logistic Regression | 88% | 46% (18/39) |
| Decision Tree | 82% | 15% (6/39) |

Logistic Regression outperformed Decision Tree on this dataset.

## Key Findings

- **Overtime** was the strongest and most consistent predictor of attrition across both models
- **Monthly income** — leavers earned ~$4,787 avg vs ~$6,832 for stayers
- **Tenure** — leavers averaged 5.1 years vs 7.4 years for stayers
- **Sales department** had the highest attrition rate at 20.63%
- **Laboratory Technicians** and **frequent business travellers** showed elevated attrition risk
- **Class imbalance** (84% stayed, 16% left) was a key limitation — the model is biased toward predicting "No"

## Limitations & Future Work

- Class imbalance could be addressed with SMOTE (oversampling) or class weights
- Random Forest or XGBoost would likely outperform both models
- A threshold adjustment on Logistic Regression could improve recall for actual leavers

## How to Run

1. Clone the repo
2. Install dependencies: `pip install pandas numpy matplotlib seaborn scikit-learn jupyter`
3. Run ETL: `python src/etl.py`
4. Open notebook: `jupyter notebook notebooks/attrition_analysis.ipynb`
5. Run SQL queries in DB Browser for SQLite using `sql/analysis_queries.sql`
