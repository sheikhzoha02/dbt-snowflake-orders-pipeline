{% snapshot snap_customers %}

{{
  config(
    target_schema='snapshots',
    unique_key='customer_id',
    strategy='check',
    check_cols=[
      'customer_name',
      'customer_address',
      'phone',
      'account_balance',
      'market_segment',
      'customer_comment'
    ]
  )
}}

select
    customer_id,
    customer_name,
    customer_address,
    nation_id,
    phone,
    account_balance,
    market_segment,
    customer_comment
from {{ ref('stg_customers') }}

{% endsnapshot %}
