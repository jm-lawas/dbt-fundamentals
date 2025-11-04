select 
    sum(count_orders_last_90_days) as n_orders90, 
    sum(count_orders) as n_orders
from {{ ref("customers") }}
having  n_orders90 > n_orders 
