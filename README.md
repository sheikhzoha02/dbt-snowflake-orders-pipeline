# dbt Snowflake Orders Pipeline

A dbt project on Snowflake that turns TPC-H sample orders and customers into a tested analytics pipeline.

The project uses a layered warehouse pattern:

```text
RAW (Snowflake TPC-H)
  → staging views
  → intermediate views
  → incremental mart table
  → SCD2-style snapshots
```

## What this project does

- Reads `orders` and `customer` from `snowflake_sample_data.tpch_sf1`
- Stages and renames source columns
- Keeps urgent orders and enriches them with customer attributes
- Builds an incremental fact table `fct_orders`
- Snapshots customers, orders, and the fact table so historical changes are kept

## Project layout

| Path | Role |
|---|---|
| `models/staging/` | Source definitions, staging models, and tests |
| `models/intermediate/` | Urgent-order enrichment |
| `models/marts/` | Incremental fact table |
| `snapshots/` | History snapshots |
| `models/example/` | Early dbt starter models kept from the first project setup |

## Notes

| Note | Topic |
|---|---|
| [`notes/01-overview.md`](notes/01-overview.md) | Purpose, source data, and warehouse layers |
| [`notes/02-model-layers.md`](notes/02-model-layers.md) | Staging, intermediate, and mart models |
| [`notes/03-snapshots-and-incremental-loads.md`](notes/03-snapshots-and-incremental-loads.md) | Incremental merge and snapshot history |

## Run

Configure a Snowflake profile named `snowflake_project`, then:

```bash
dbt debug
dbt run
dbt test
dbt snapshot
```
