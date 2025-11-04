
with customer_orders as(
Select
sum(count_orders_last_90_days) as customers_orders_last_90_days_count
from {{ ref('customers') }}
),

total_orders as(
select
count (*) as orders_count
from {{ ref('orders') }}
),

joined as (
    select
        *
    from customer_orders
    cross join total_orders  -- The cross join is only one possible way
    where customers_orders_last_90_days_count > orders_count
)

select
    *
from joined