

with
    customers as (select * from {{ ref("customers") }}),
    customer_order_stats as (
        select *
        from {{ ref('int_marketing__customer_order_stats') }}
    ),
    customers_orders_joined as (
        select c.customer_id, o.* exclude (customer_id)
        from customers as c
        left join customer_order_stats as o on (c.customer_id = o.customer_id)  -- using ?
    )

select *
from customers_orders_joined
