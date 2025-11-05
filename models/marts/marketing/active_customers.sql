
{# with cust_order_status as (
    select
        customer_id,
        sum(case when order_status = 'ordered' then 1 else 0 end) orders_ordered,
        sum(case when order_status = 'pending' then 1 else 0 end) orders_pending,
        sum(case when order_status = 'cancelled' then 1 else 0 end) orders_cancelled,
        sum(case when order_status = 'delivered' then 1 else 0 end) orders_delivered,
        count(1) as orders_total,
        avg(total_amount) as avg_order_amount
    from {{ ref('orders') }}
    group by 1
) ,
#}
with cust_order_status as (
    select
        *
    from {{ ref('int_marketing__customer_order_stats') }}
),

customers as (
    select
        customer_id,
        first_name,
        last_name
    from {{ ref('customers') }}
),

cust_order_status_final as (
    select
        customers.*,
        cust_order_status.* exclude(customer_id)
    from customers
    join cust_order_status
    on customers.customer_id = cust_order_status.customer_id
)

select
    *
from cust_order_status_final