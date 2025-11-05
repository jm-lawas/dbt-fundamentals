select
    customer_id,
    {% for item in ['ordered', 'pending', 'cancelled', 'delivered'] -%}
    sum(case when order_status = '{{ item }}' then 1 else 0 end) as orders_{{ item }}{% if not loop.last %},{% endif %}
    {% endfor %},
    count(*) as orders_total,
    round(avg(total_amount), 2) as avg_order_amount
from {{ ref('orders') }}
group by 1