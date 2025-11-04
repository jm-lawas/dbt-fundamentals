with orders as (
    select
        count(*) as orders_count
    from {{ ref('orders') }}
),

customers as (
    select
        sum(count_orders_last_90_days) as customer_orders_last_90_days_count
    from {{ ref('customers') }}
),

joined as (
    select 
        *
    from orders
    cross join customers
    where customers.customer_orders_last_90_days_count > orders.orders_count
)

select 
    *
from joined