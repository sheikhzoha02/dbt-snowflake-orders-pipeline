# Overview

This repository is a dbt project for Snowflake. It is a small warehouse pipeline, not a generic dbt test sandbox.

## Source data

The source is Snowflake’s public TPC-H sample dataset:

- database: `snowflake_sample_data`
- schema: `tpch_sf1`
- tables: `orders`, `customer`

`models/staging/_sources.yml` declares these tables as the RAW layer and adds basic uniqueness and null tests.

## Warehouse layers

The models follow the usual dbt layering:

1. **Staging** cleans and renames source columns.
2. **Intermediate** applies business filters and joins.
3. **Marts** stores the analytics-ready fact table.
4. **Snapshots** keep history when tracked attributes change.

```text
tpch.orders / tpch.customer
        ↓
stg_orders / stg_customers
        ↓
int_orders_enriched
        ↓
fct_orders
        ↓
snap_orders / snap_customers / snap_fct_orders
```

## Why the layers exist

Staging isolates source names such as `o_orderkey` from later models. Intermediate holds the urgent-order rule and the customer join. Marts is the table a dashboard or analyst would query. Snapshots answer “what did this row look like before it changed?”

## Materializations

From `dbt_project.yml`:

- staging: views
- intermediate: views
- marts: tables
- `fct_orders` itself is incremental

Views keep staging cheap. The mart is a table because it is the consumed output.
