# Crime Prediction in San Francisco Neighborhoods

This repository contains the code and paper for a crime prediction analysis that examines how short-term temporal patterns and crime composition relate to monthly incident totals across San Francisco neighborhoods. The analysis uses police incident reports from 2023–2024 and applies panel data regression models to estimate key predictors of neighborhood crime activity.

## Author

**Abhiram Bhokre**  
9 December 2025  

## Overview

The goal of this project is to understand which factors help explain monthly variation in reported crime incidents at the neighborhood level. Specifically, we investigate whether:

- Crime levels carry over from one month to the next (temporal persistence),  
- Crime composition (share of violent incidents) is associated with incident totals, and  
- Timing of incidents (share occurring during evening hours) relates to overall crime activity.

To answer this, we construct a neighborhood–month panel dataset and estimate both a pooled OLS model and a neighborhood fixed-effects model.

## Data

### Source

The primary dataset is:

**San Francisco Police Department Incident Reports: 2018 to Present**  
[@SFOpenDataCrime2025]  
Available from the San Francisco Open Data Portal.

### License

This dataset is published under the San Francisco City & County open data policies. Users should refer to the portal terms of service and Open Data policy for use and redistribution rights.

### Overview

- Incident-level data with timestamps, crime categories, neighborhood identifiers, and location information.  
- Aggregated to a monthly level by neighborhood for modeling.

---

## Repository Structure

```text
Math_261A_Paper_2/
├── Analysis/
│   ├── data_preprocessing.R
│   ├── modeling_and_plots.R                     
├── data/
│   └── crime_panel_df.csv
│   └── panel_df_final.csv
├── Paper/
│   ├── paper_2.qmd      
│   └── paper_2.pdf
│   ├── incidents_four_panel.png
|   ├── diagnostics_model1.png
│   └── references.bib 
└── README.md                   # Project documentation (this file)
```
---

## Data Source & License

- **Dataset:** *Police Department Incident Reports: 2018–Present*  
- **Publisher:** City & County of San Francisco  
- **Source:** [SF Open Data Portal – Police Incidents](https://data.sfgov.org/)  
- **Direct Access Link:**  
  https://data.sfgov.org/Public-Safety/Police-Department-Incident-Reports-2018-to-Present/wg3w-h783  
- **License:** Published under the City and County of San Francisco **Open Data Policy**  
  (public use permitted with attribution; see portal Terms of Use)

Each row in the raw dataset represents a **single police-reported incident**, including:

- Date and time of occurrence  
- Crime category and subcategory  
- Incident description and resolution  
- Neighborhood and geographic coordinates  
- Reporting metadata  

For this project, the incident-level data were aggregated into a  
**neighborhood × month panel (2023–2024)**.  
From this processed dataset, the following variables were constructed:

- **TotalIncidents** – total incidents per neighborhood-month  
- **Lag1TotalIncidents** – incident count from the previous month  
- **ViolentShare** – proportion of monthly incidents classified as violent  
- **EveningShare** – proportion of incidents occurring during evening hours  

These variables form the basis of the panel-data regression models used to analyze short-term crime dynamics across San Francisco neighborhoods.


---



## Statistical Methods

This project uses two regression models to examine how monthly crime levels vary across San Francisco neighborhoods: a pooled OLS model and a neighborhood fixed-effects model. Both models use neighborhood–month observations.

---

### **1. Pooled Ordinary Least Squares (OLS) Model**

The pooled model estimates overall associations across all neighborhoods:

```math
\text{TotalIncidents}_{n,t}
= \beta_0
+ \beta_1\,\text{Lag1TotalIncidents}_{n,t-1}
+ \beta_2\,\text{ViolentShare}_{n,t}
+ \beta_3\,\text{EveningShare}_{n,t}
+ \varepsilon_{n,t}

Where:

TotalIncidents_{n,t} — total incidents in neighborhood n during month t  
Lag1TotalIncidents_{n,t-1} — previous month's total incidents  
ViolentShare_{n,t} — share of monthly incidents classified as violent  
EveningShare_{n,t} — proportion of incidents occurring during evening hours  
beta_0, beta_1, beta_2, beta_3 — coefficients to be estimated  
epsilon_{n,t} — error term  

### 2. Neighborhood Fixed-Effects Model

The fixed-effects specification is:

```math
\text{TotalIncidents}_{n,t}
= \beta_1\,\text{Lag1TotalIncidents}_{n,t-1}
+ \beta_2\,\text{ViolentShare}_{n,t}
+ \beta_3\,\text{EveningShare}_{n,t}
+ \alpha_n
+ \gamma_t
+ \varepsilon_{n,t}

Where:

alpha_n — neighborhood fixed effect (time-invariant characteristics)

gamma_t — year–month effects capturing citywide temporal shifts

Remaining terms are defined as in the pooled OLS model:
    TotalIncidents_{n,t}
    Lag1TotalIncidents_{n,t-1}
    ViolentShare_{n,t}
    EveningShare_{n,t}
    beta_1, beta_2, beta_3
    epsilon_{n,t}



---

## Use of LLMs

This project made limited use of **Large Language Models (LLMs)** to assist with:
- Initial brainstorming for research on project topic/dataset 
- Formatting the README, Quarto syntax, and LaTeX equations  

All analysis, code execution, interpretation, and writing decisions were independently verified by the author.

---

##  License

This project is distributed under the terms of the **MIT License**.  
You are free to use, modify, and distribute the materials provided that proper attribution is given.

- **Dataset License:** [Open Data Commons Attribution License (ODC-By 1.0)](https://opendatacommons.org/licenses/by/1-0/)  
- **Software License:** [MIT License](https://opensource.org/licenses/MIT)

---

## Acknowledgments

Special thanks to:
- **Professor Dr. Peter A. Gao**, San José State University — for guidance on statistical modeling and reproducibility standards.  
- **R Core Team (2024)** — for providing the open-source software environment used in this analysis.  
- **SF Open Data Portal – Police Incidents** — for making publicly available the dataset that forms the foundation of this study.

---



