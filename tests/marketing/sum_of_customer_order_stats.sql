select *
from {{ ref("int_marketing__customer_order_stats") }}
where
    orders_ordered + orders_pending + orders_cancelled + orders_delivered
    != orders_total
