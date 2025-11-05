select
    sum(count_orders_last_90_days) as n_orders90,
    sum(count_orders) as n_orders90
from {{ ref('customers') }}
having nn_orders90 > n_orders