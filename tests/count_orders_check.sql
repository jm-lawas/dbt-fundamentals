with orders as (
    select
        count(*) as total_order_count
    from {{ ref('orders') }}
),

customers as (
    select
        sum(count_orders_last_90_days) as total_customer_orders_90
    from {{ ref('customers') }}
)

    select
        *
    from customers
    left join orders
    on(true)
    where customers.total_customer_orders_90 > orders.total_order_count
    