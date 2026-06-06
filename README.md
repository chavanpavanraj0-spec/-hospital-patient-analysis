# -hospital-patient-analysis
SQL analysis of 14,620 cardiology 

# 🏥 Hospital Patient Data Analysis

**Tool:** MySQL Workbench  
**Author:** Pavanraj Chavan  
**Duration:** January 2025 - June 2025  
**Dataset:** 14,620 Cardiology Patients

## Project Overview
Analysis of cardiology patient data to identify 
key mortality risk factors using MySQL.

## Key Findings
- Emergency patients have 21x higher death rate than OPD (7.48% vs 0.35%)
- ICU patients with 7+ day stay have 8.72% death rate
- ACS is most common ICU disease (4,940 patients)
- Patients with 5 comorbidities have 10.23% death rate
- Expiry patients had avg urea of 89 vs 46 in discharged patients

## Analysis Sections
1. Data Quality Check
2. Statistical Analysis
3. Patient Demographics
4. Outcome Analysis
5. Risk Factor Analysis (Smoking, Alcohol, DM, HTN)
6. Comorbidity Burden Score
7. ICU Stay & Death Rate Analysis
8. Lab Values vs Outcome
9. Emergency vs OPD Comparison

## SQL Concepts Used
- GROUP BY, ORDER BY
- CASE WHEN
- UNION ALL
- Aggregate Functions (COUNT, SUM, AVG, ROUND)
- Subqueries
- Statistical Functions (STD, MIN, MAX)
