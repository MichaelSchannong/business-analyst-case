# Customer Analytics – End-to-End Business Case

## Overview
This project is an end-to-end data analytics case demonstrating
how to translate business questions into actionable insights
using modern analytics tools.

The project covers:
- Business problem framing
- SQL (CTEs and window functions)
- Python-based analysis
- Power BI dashboarding
- Well-documented notebooks (Markdown + code)

## Business Case
The goal is to analyze customer behavior and understand
the relationship between product usage and business value.

The analysis focuses on:
- Identifying high-value customers
- Understanding usage trends over time
- Detecting customers at risk of churn
- Supporting data-driven decision making

## Data Model
The analysis is based on four tables in `data/`:

1. customers  
   Customer master data, segmentation, plan and churn status

2. usage_monthly  
   Monthly product usage metrics (logins, active days)

3. invoices_monthly  
   Revenue and payment transactions

4. support_tickets  
   Customer support history

## Approach
The project follows a structured analytical workflow:
1. Business understanding and problem definition
2. Data modeling and integration using SQL
3. Analytical exploration and validation in Python
4. Insights, conclusions, and recommendations
5. Executive-ready Power BI dashboard

All steps are documented in the notebooks in `notebooks/`.

## Mappestruktur

| Mappe | Område | Indhold |
|---|---|---|
| `data/` | Data | Kildedata som CSV-filer. Rå data ændres ikke. |
| `sql/` | SQL | Scripts til MySQL: tabeller og views |
| `notebooks/` | Analyse | Python-notebooks. Start med `00_oversigt.ipynb`. |
| `src/` | Kode | Hjælpefunktioner, fx databaseforbindelse (`db.py`) |
| `Powerbi/` | Power BI | Rapport og semantisk model (`.pbip`) |

Kør i denne rækkefølge: SQL, derefter analyse, til sidst Power BI.

## Deliverables
- Reproducible analytics pipeline
- Business-focused insights
- Power BI dashboard connected to MySQL

## Running the Power BI report
1. Load the data with `sql/churn_5y_mysql.sql` into your own MySQL database, then create the view with `sql/Mysql_view.sql`.
2. Open `Powerbi/business_case_ Churn.pbip` in Power BI Desktop.
3. Set the parameters `MySqlServer` and `MySqlDatabase` to your own server and database, and refresh.
