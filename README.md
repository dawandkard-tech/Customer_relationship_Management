# Customer_relationship_Management
Data analysis project showcasing the Customer relationship Management analysis using excel ,powerbi and sql
CRM Analytics: Lead & Opportunity Performance Dashboard

A full end-to-end analytics project built on Salesforce CRM data — from raw data cleaning in Python and SQL, through to interactive dashboards in Power BI and Excel, and a final stakeholder presentation.


📌 Overview

This project analyzes the sales funnel of a Salesforce CRM system, tracking how Leads convert into Accounts and Opportunities, and how deals move through the sales pipeline. The goal is to give sales and business teams clear visibility into conversion performance, pipeline health, and revenue potential — enabling faster, data-driven decisions.

Business objectives:


Improve lead conversion rate (baseline: 10.33%)
Increase opportunity win rate (baseline: 42.77%)
Improve pipeline visibility and forecasting accuracy
Surface actionable insights on top-performing channels and industries



📂 Dataset

Data was sourced from a Salesforce CRM export, consisting of three related tables:

TableRecordsDescriptionAccount3,052Master company database — customers, prospects, partners, resellers across 16 industriesLead10,000Potential customers — source, status, conversion outcome, locationOpportunity4,646Active/closed sales deals — stage, amount, win/loss outcome


🛠️ Tools & Technologies


Python (Pandas) — data loading, exploratory data analysis (EDA), and data cleaning
SQL (MySQL / PostgreSQL / SQL Server compatible) — KPI queries and aggregations
Power BI (Power Query, DAX) — interactive dashboard and data modeling
Excel — pivot tables and a parallel dashboard build
Tableau — supplementary dashboard visualization
Gamma — final presentation deck design



🔄 Steps / Workflow


Data Import & Loading
Loaded the Account, Lead, and Opportunity CSV/XLSX files into Python using Pandas for initial inspection.
Exploratory Data Analysis (EDA)
Reviewed data types, distributions, missing values, and relationships across the three tables.
Data Cleaning

Handled null values in Amount and Close Date
Standardized Lead Source categories
Removed duplicate Opportunity IDs
Verified and corrected data types across all columns



SQL KPI Analysis
Loaded cleaned data into a relational database (MySQL) and ran KPI queries covering:

Total leads, conversion rate, converted accounts/opportunities
Leads by source, industry, and status
Pipeline value (total & open), win rate, loss rate
Monthly trends for expected vs. forecasted amount
Opportunities by stage and industry
Full-funnel summary (lead → opportunity → won)



Dashboard Building
Connected the cleaned data to Power BI (via Power Query) and Excel to build interactive dashboards with slicers, funnel visuals, and trend charts. A Tableau version was also produced for comparison.
Reporting & Presentation
Summarized findings, business impact, and recommendations into a final presentation deck designed in Gamma.



📊 Dashboards

Two core dashboards were built (each available in Power BI, Excel, and Tableau):

Lead Performance Dashboard


Dynamic slicers: Lead Source, Status, Industry, Year
Conversion funnel: Leads → Accounts → Opportunities
Source analysis: conversion % by channel
Year-over-year trend: total vs. converted leads
Industry breakdown


Opportunity Performance Dashboard


Pipeline value: total and open
Win rate / loss rate by stage and industry
Monthly trend: closed-won vs. total closed
Expected vs. forecasted amount by stage


Files included:


EXCEL_DASHBOARD_CRM.xlsx — Excel dashboard with pivot tables
power_bi_dashboard_CRM.pbix — Power BI dashboard file
CRM_SQL_KPIS_Query.sql — All KPI SQL queries
CRM_Analytics_Final_Presentation.pptx — Final stakeholder presentation



✅ Results & Key Insights

MetricValueTotal Leads10,000Lead Conversion Rate10.33%Converted Accounts1,016Converted Opportunities411Total Opportunities4,646Total Open Opportunities1,272Win Rate42.77%Loss Rate57.23%

Top findings:


Website and Field Sales are the highest-ROI lead channels — highest conversion rates
Inside Sales drives 28% of lead volume but under 2% conversion — indicates a process gap
Biopharma/Pharma industry shows a near 50/50 win-loss split — signals highly competitive deal cycles
$13M+ in near-term, closeable pipeline identified through weighted forecasting


Business impact:


Unlocked a trackable pipeline of $1.02B with weighted forecasting for accurate revenue projections
Set a target to lift lead conversion from 10.33% → 15%+
Set a target to improve win rate by +15% from the 42.77% baseline



▶️ How to Run


Set up the database


bash   mysql -u <username> -p < CRM_SQL_KPIS_Query.sql

Update the LOAD DATA LOCAL INFILE file paths in the script to point to your local CSV files, and ensure local_infile is enabled on your MySQL server.


Run Python EDA/cleaning scripts


bash   pip install pandas
   python eda_cleaning.py


Open the dashboards

Power BI: open power_bi_dashboard_CRM.pbix in Power BI Desktop and refresh the data source
Excel: open EXCEL_DASHBOARD_CRM.xlsx and refresh pivot tables/connections



View the presentation
Open CRM_Analytics_Final_Presentation.pptx for the full summary of findings and business recommendations.



👤 Author

Darshan Dawandkar — Data Analyst
CRM Analytics Project — Salesforce CRM Data (2026)
