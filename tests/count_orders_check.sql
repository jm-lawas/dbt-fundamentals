with orders as (
    select
        count(*) as orders_count
    from {{ ref('orders') }}
),

customers as (
    select
        sum(count_orders_last_90_days) as customers_orders_last_90_days_count
    from {{ ref('customers') }}
),

joined as (
    select
        *
    from customers
    left join orders
    on (true)  -- The cross join is only one possible way
    where customers_orders_last_90_days_count > orders_count
)

select
    *
from joined