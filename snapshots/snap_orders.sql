{% snapshot snap_orders %}

{{
  config(
    target_schema='snapshots',
    unique_key='order_id',
    strategy='check',
    check_cols=[
      'customer_id',
      'order_status',
      'total_price',
      'total_price_with_tax',
      'order_date',
      'order_priority',
      'clerk',
      'ship_priority',
      'order_comment'
    ]
  )
}}

select
    order_id,
    customer_id,
    order_status,
    total_price,
    total_price_with_tax,
    order_date,
    order_priority,
    clerk,
    ship_priority,
    order_comment
from {{ ref('stg_orders') }}

{% endsnapshot %}
