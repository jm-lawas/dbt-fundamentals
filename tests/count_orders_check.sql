with orders as (
    select
        count(*) as total_orders
    from {{ ref('orders') }}
),

customers as (
    select
        sum(count_orders_last_90_days) as customers_orders_last_90_days_count
    from {{ ref('customers') }}
),

joined as (
    select * 
    from orders
    cross join customers 
    where customers_orders_last_90_days_count > total_orders
)

select * from joined