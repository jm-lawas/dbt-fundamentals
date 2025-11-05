select
    customer_id,

    -- Customer order stats calculations
    {{order_status_count(['ordered','pending','cancelled','delivered'])}},

    count(*) as orders_total,
    round(avg(total_amount), 2) as avg_order_amount

from {{ ref("orders") }}
group by customer_id
