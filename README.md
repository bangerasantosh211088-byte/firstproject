# Wrisk Analytics Engineering Exercise
### Santosh Bangera

**Live Dashboard:** https://datastudio.google.com/reporting/c7403a65-8541-4dd0-a0f2-7ddc88139888

**GitHub:** https://github.com/bangerasantosh211088-byte/firstproject

---

## Overview
An end-to-end analytics engineering solution built on a modern data stack:
- **BigQuery** — cloud data warehouse hosting raw and transformed data
- **dbt Cloud** — transformation layer with staging, intermediate and mart models
- **Looker Studio** — live dashboard for business stakeholders

---

## Data Model Architecture
Three-layer dbt structure — Raw → Staging → Intermediate → Marts

### Staging layer
Clean, cast and rename raw source data. One model per source table:
- `stg_proposals` — customer journeys, drop-out status, car and user details
- `stg_quotes` — insurer responses, premiums and purchase flags
- `stg_decline_reasons` — granular reasons per declined quote
- `stg_transactions` — monthly premium payment attempts

### Intermediate layer
- `int_proposals_with_quotes` — aggregates quote data per proposal, adds purchase flags and best premium

### Mart layer
Single source of truth tables for BI and reporting:
- `mart_customer_journey` — one row per proposal, full funnel from landing to payments
- `mart_decline_analysis` — one row per decline reason, enriched with proposal and quote context

---

## KPIs Tracked
1. **Proposal Completion Rate** — % of users who complete the form
2. **Quote Rate** — % of completed proposals that receive at least one quoted premium
3. **Conversion Rate** — % of quoted proposals that result in a purchase
4. **Decline Rate by Reason** — breakdown of why insurers declined
5. **Payment Success Rate** — % of monthly payments that succeed

---

## Data Quality & Testing
- `unique` and `not_null` on all primary keys
- `accepted_values` on all status and categorical fields
- `relationships` tests ensuring referential integrity across tables
- Volume anomaly logic to flag unexpected data spikes before they reach downstream models

---

## Late Arriving Data
Mart uses proposal grain with LEFT JOINs so late purchases or payments attach to the correct proposal automatically on every pipeline rerun.

---

## How to Run
dbt run — builds all models in dependency order
dbt test — runs all data quality tests