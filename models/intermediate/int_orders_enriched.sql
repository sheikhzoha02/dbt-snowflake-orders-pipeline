with orders as (
    select * from {{ ref('stg_orders') }}
),

customers as (
    select * from {{ ref('stg_customers') }}
),

urgent_orders as (
    select *
    from orders
    where order_priority = '1-URGENT'
),

enriched as (
    select
        o.order_id,
        o.customer_id,
        o.order_date,
        o.order_status,
        o.total_price,
        o.total_price_with_tax,
        o.order_priority,
        o.clerk,
        o.ship_priority,
        o.order_comment,
        c.customer_name,
        c.market_segment,
        c.account_balance,
        c.nation_id
    from urgent_orders o
    left join customers c
        on o.customer_id = c.customer_id
)

select * from enriched
