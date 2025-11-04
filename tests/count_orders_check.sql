SELECT
    sum(c.count_orders_last_90_days) as sum_90,
    count(o.order_id) as total_orders
from {{ ref('customers') }} c, {{ ref('orders') }} o
having sum_90 > total_orders