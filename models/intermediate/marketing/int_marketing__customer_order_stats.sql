{{
    config(
        materialized='ephemeral'
    )
}}

select
    customer_id,
    sum(case when order_status = 'ordered' then 1 else 0 end) as orders_ordered,
    sum(case when order_status = 'pending' then 1 else 0 end) as orders_pending,
    sum(case when order_status = 'cancelled' then 1 else 0 end) as orders_cancelled,
    sum(case when order_status = 'delivered' then 1 else 0 end) as orders_delivered,
    count(1) as orders_total,
    avg(total_amount) as avg_order_amount
from {{ ref('orders') }}
group by 1