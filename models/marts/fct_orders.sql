{{
  config(
    materialized='incremental',
    unique_key='order_id',
    incremental_strategy='merge',
    on_schema_change='sync_all_columns'
  )
}}

with enriched_orders as (
    select * from {{ ref('int_orders_enriched') }}
)

select
    order_id,
    customer_id,
    order_date,
    order_status,
    total_price,
    total_price_with_tax,
    order_priority,
    clerk,
    ship_priority,
    order_comment,
    customer_name,
    market_segment,
    account_balance,
    nation_id
from enriched_orders

{% if is_incremental() %}
where order_date >= (
    select coalesce(dateadd(day, -3, max(order_date)), '1900-01-01')
    from {{ this }}
)
{% endif %}
