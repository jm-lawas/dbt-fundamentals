with orders as (
    select count(*) as order_count
    from {{ ref('orders') }}

),

customers as (
    select sum(count_orders_last_90_days) as count_orders_last_90_days
    from {{ ref('customers') }}
),

joined as (
    select *
    from orders
    cross join customers
    where count_orders_last_90_days > order_count

)

select * 
from joined