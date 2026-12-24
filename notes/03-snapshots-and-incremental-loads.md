# Snapshots and incremental loads

## Incremental load

A full rebuild would recompute every urgent order on every run. `fct_orders` instead loads only recent rows.

On the first run, dbt builds the full table. On later runs, `is_incremental()` is true, and the model reads orders from the last three days of `order_date`. The merge strategy uses `order_id` to decide insert vs update.

The three-day lookback catches late-arriving or recently changed orders without scanning the whole history every time.

## Snapshots

A snapshot stores row history. This project uses the `check` strategy: if any listed column changes, dbt closes the old snapshot row and inserts a new current row.

That is SCD Type 2 behavior:

- the old version gets an end timestamp
- the new version becomes the current row

Snapshots in this project:

| Snapshot | Source | Tracks |
|---|---|---|
| `snap_customers` | `stg_customers` | name, address, phone, balance, segment, comment |
| `snap_orders` | `stg_orders` | status, price, date, priority, clerk, shipping |
| `snap_fct_orders` | `fct_orders` | fact-table attributes |

`unique_key` identifies the business row. `check_cols` lists the attributes that create a new history version.

## How to read a snapshot table

dbt adds metadata columns such as:

- `dbt_valid_from`
- `dbt_valid_to`
- `dbt_scd_id`

The current version has a null `dbt_valid_to`. Older versions have an end timestamp.

## Commands

```bash
dbt run        # build staging, intermediate, and marts
dbt test       # run schema tests
dbt snapshot   # update history tables
```

Run snapshots after the models they depend on, so the snapshot sees the latest staged or mart data.
