# Victoria Population & Housing Census Analysis

## Overview

This project analyses 2021 Australian Census data across Victorian Statistical Area Level 2 (SA2) regions to explore population distribution, housing availability, occupancy patterns, and demographic composition.

The project follows a Python-first analytical workflow. Python is used for data auditing, validation, exploratory data analysis, data integration, feature engineering, outlier detection, and statistical analysis. SQL provides additional querying, while Power BI is used as the interactive reporting layer.

## Key Questions

- How is population distributed across Victorian SA2 regions?
- How strongly are population and private dwelling counts related?
- Which SA2 regions have unusually high persons-per-private-dwelling ratios?
- Is housing occupancy associated with the proportion of residents aged 20–39?

## Workflow

1. Data Audit — Checked dataset structure, missing values, duplicates, data types, ABS special values, and SA2 identifiers.
2. Exploratory Analysis — Analysed population distributions, regional variation, descriptive statistics, outliers, and age patterns.
3. Population & Housing Analysis — Merged Census datasets, engineered housing and demographic measures, identified high-occupancy regions using the IQR method, and tested relationships using correlation analysis.
4. Reporting — Prepared reporting-ready data in Python, supported additional analysis with SQL, and developed an interactive Power BI dashboard.

## Key Findings

- Population and private dwelling counts showed a strong positive relationship (r ≈ 0.88).
- Eight SA2 regions with zero recorded private dwellings were excluded from ratio calculations to avoid invalid results.
- Three SA2 regions were identified as having unusually high persons-per-private-dwelling ratios using the IQR method.
- The relationship between the proportion of residents aged 20–39 and housing occupancy was negligible (r ≈ -0.02), suggesting that age composition alone does not explain higher occupancy.

## Tools & Skills

Python: Pandas, Matplotlib, Jupyter Notebook  
Analysis: Data validation, EDA, data integration, feature engineering, IQR outlier detection, correlation analysis  
Reporting & Querying: Power BI, SQL  
Data Source: Australian Bureau of Statistics (ABS), 2021 Census

## Repository Structure

`text
├── notebooks/
│   ├── 01_data_audit.ipynb
│   ├── 02_exploratory_data_analysis.ipynb
│   └── 03_population_housing_analysis.ipynb
├── sql/
│   └── victoria_sa2_analysis.sql
├── powerbi/
│   └── population_housing_dashboard.pbix
├── docs/
│   └── data_dictionary.csv
└── PROJECT_DEFINITION.md


This project is part of a broader data analytics portfolio designed to demonstrate complementary analytical tools and techniques across real-world datasets.
