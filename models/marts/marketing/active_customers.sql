{{
    config(
        materialized='table'
    )
}}


with customers as (
    select
        *
    from {{ ref('customers') }}
),

order_stats as (
    select
       *
    from {{ ref('int_marketing__customer_order_stats') }}
),

joined as (
    select
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        order_stats.orders_ordered,
        order_stats.orders_pending,
        order_stats.orders_cancelled,
        order_stats.orders_delivered,
        order_stats.orders_total,
        order_stats.avg_order_amount
    from customers
    inner join order_stats on (customers.customer_id = order_stats.customer_id )
)

select * from joined
