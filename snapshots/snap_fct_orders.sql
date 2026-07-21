{% snapshot snap_fct_orders %}

{{
  config(
    target_schema='snapshots',
    unique_key='order_id',
    strategy='check',
    check_cols=[
      'customer_id',
      'order_date',
      'order_status',
      'total_price',
      'total_price_with_tax',
      'order_priority',
      'clerk',
      'ship_priority',
      'customer_name',
      'market_segment',
      'account_balance',
      'nation_id'
    ]
  )
}}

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
from {{ ref('fct_orders') }}

{% endsnapshot %}
