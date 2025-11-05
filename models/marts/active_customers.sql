{{
    config(
        materialized='table'
    )
}}

with customers as (
    select *
    from {{ ref('customers') }}
),
customer_order_stats as (
    select
        customer_id,
        sum(case when order_status = 'ordered' then 1 else 0 end) as orders_ordered,
        sum(case when order_status = 'pending' then 1 else 0 end) as orders_pending,
        sum(case when order_status = 'cancelled' then 1 else 0 end) as orders_cancelled,
        sum(case when order_status = 'delivered' then 1 else 0 end) as orders_delivered,
        count(*) as orders_total,
        round(avg(total_amount),2) as avg_order_amount
    from {{ ref('orders') }}
    where ordered_at > dateadd(week,-7, current_date())
    group by customer_id 
),

joined as (
    select
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        customer_order_stats.orders_ordered,
        customer_order_stats.orders_pending,
        customer_order_stats.orders_cancelled,
        customer_order_stats.orders_delivered,
        customer_order_stats.orders_total,
        customer_order_stats.avg_order_amount
    from customers
    inner join customer_order_stats on (customers.customer_id = customer_order_stats.customer_id)
)

select *
from joined

