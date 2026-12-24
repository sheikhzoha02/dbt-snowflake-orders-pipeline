# Model layers

## Staging

`stg_customers` reads `customer` and renames columns:

- `c_custkey` → `customer_id`
- `c_name` → `customer_name`
- `c_mktsegment` → `market_segment`

`stg_orders` reads `orders` and renames columns:

- `o_orderkey` → `order_id`
- `o_custkey` → `customer_id`
- `o_totalprice` → `total_price`

It also adds `total_price_with_tax = total_price * 1.1`.

Staging tests check keys, required fields, and accepted market segments.

## Intermediate

`int_orders_enriched` keeps only urgent orders:

```sql
where order_priority = '1-URGENT'
```

It then left-joins customer attributes such as name, market segment, account balance, and nation.

This layer is the business rule layer. Later models do not need to repeat the urgent-order filter or the join.

## Marts

`fct_orders` is the fact table. It selects the enriched urgent orders and loads them incrementally.

Config:

- `materialized='incremental'`
- `unique_key='order_id'`
- `incremental_strategy='merge'`

On later runs, it reloads a small lookback window:

```sql
order_date >= max(order_date) - 3 days
```

Merge on `order_id` updates existing orders and inserts new ones.

## Tests

Schema tests cover:

- unique and not-null keys
- accepted values, for example only `1-URGENT` in the fact table
- a relationship from `fct_orders.customer_id` to `stg_customers.customer_id`

These tests check that the pipeline stays consistent after each run.

## Starter models

`models/example/` still contains the original dbt tutorial models. The working pipeline is in `staging`, `intermediate`, `marts`, and `snapshots`.
