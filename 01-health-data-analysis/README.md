# Health Data Analysis – Africa

## 1. Project Overview

This project focuses on analyzing health data from multiple countries to assess key public health indicators, compare national health situations, and identify areas requiring particular attention.

The main objective is to transform raw data into meaningful insights that can support evidence-based public health decision-making.

## 2. Project Objectives

- Assess key public health indicators.
- Compare health outcomes across countries.
- Examine DTP3 vaccination coverage.
- Analyze mortality, disease incidence, and access to healthcare indicators.
- Develop data-driven recommendations based on the findings.

## 3. Tools and Technologies

- **PostgreSQL / SQL:** Data preparation, transformation, and structuring.
- **Power BI:** Data modeling, visualization, and analysis.
- **DAX:** Development of analytical measures and dynamic indicators.

## 4. Dashboard Preview
### Overall Health Overview

![Health Overview](images/overview.PNG)

### DTC3 Vaccination Coverage Analysis

![DTC3 Vaccination](images/dtc3_vaccination.PNG)

### Health Indicators Analysis

![Health Indicators](images/health_indicators.PNG)

## 5. Project Files

### Power BI Dashboard

[Download the Power BI Dashboard (.pbix)](health-data-analysis-dashboard.pbix)

### SQL Scripts

- [Health Measurements View](sql/01_v_mesure_sante.sql)
- [Disease Outbreaks View](sql/02_v_flambee.sql)
- [Country-Level KPI View](sql/03_v_kpi_pays.sql)

## 6. Methodology

1. Data exploration and understanding.
2. Data preparation and transformation using SQL.
3. Creation of analytical views in PostgreSQL.
4. Data modeling and analysis in Power BI.
5. Development of indicators and visualizations.
6. Interpretation of findings and formulation of recommendations.

## 7. Project Limitations

- Uneven data availability across countries and indicators.
- Differences in the reference years of available measurements.
- Country comparisons must consider demographic and public health contexts.
- The findings describe the available data and do not, by themselves, establish causal relationships.

## 8. Recommendations

Based on the analysis, the following actions are recommended:

### 1. Strengthen vaccination coverage in underperforming countries

With 36 countries below the 80% DTC3 coverage target in 2023, public health authorities should prioritize countries with the largest coverage gaps. Recommended actions include strengthening routine immunization services, improving access to vaccination, and monitoring progress regularly.

### 2. Improve epidemiological surveillance and outbreak management

The analysis identifies 149 outbreaks that are not yet closed. Health authorities should strengthen outbreak monitoring, improve the timeliness of case reporting, and ensure systematic follow-up until outbreaks are officially resolved.

### 3. Improve data quality and evidence-based decision-making

Health information systems should strengthen data completeness, population-based comparisons, and reporting consistency. Missing values should remain distinct from zero values, and country comparisons should use appropriate population-adjusted indicators rather than relying exclusively on absolute figures.

## 9. Author

**Marcel TSHIPEPELE**  
Junior Data Analyst | Data Management | Reporting  
Data Analyst Training – KADEA Academy (2026–April 2027)
