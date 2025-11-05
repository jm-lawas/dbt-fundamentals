-- models/marts/marketing/active_customers.sql
with customers as (
    select
        *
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
        round(avg(total_amount), 2) as avg_order_amount
    from {{ ref('orders') }}
    group by 1
),

joined as (
    select
        customer_id,
        customers.first_name,
        customers.last_name,
        customer_order_stats.* exclude (customer_id)
    from customers
    inner join customer_order_stats using (customer_id)
)

select
    *
from joined