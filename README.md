# E-Commerce Analytics Pipeline

End-to-end ELT pipeline transforming raw order data into business insights using DBT, Airflow, and Power BI.

## Architecture

Raw Data (PostgreSQL)
│
▼
DBT Pipeline
staging → marts
│
▼
Airflow DAG (daily 7am)
│
▼
Power BI Dashboard

## Tech Stack
- **DBT Core 1.11** — data transformation & testing
- **Apache Airflow 2.9** — pipeline orchestration
- **PostgreSQL 16** — data warehouse
- **Power BI** — business intelligence dashboard
- **Python** — pipeline scripting

## Key Features
- Incremental data loading — processes only new records daily
- Automated daily runs — Airflow DAG scheduled at 7am
- Data quality tests — automated DBT tests on every run
- 3 layer architecture — staging → marts
- Full pipeline documentation with DBT docs

## Pipeline Models
| Model | Layer | Type | Description |
|---|---|---|---|
| stg_orders | Staging | Incremental | Cleaned completed orders |
| stg_customers | Staging | View | Cleaned customer data |
| fct_revenue | Marts | Table | Revenue metrics per customer |

## Dashboard
Power BI dashboard showing:
- Revenue by customer
- Revenue by city
- Total revenue and order count KPIs
