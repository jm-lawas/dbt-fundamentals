select 
    customer_id,
    {%- for status in ['ordered', 'pending', 'cancelled', 'delivered'] %}
        count_if(order_status = '{{status}}') as orders_{{status}},
    {%- endfor %}
    count(*) as orders_total,
    round(avg(total_amount),2) as avg_order_amount
from {{ ref('orders') }}
group by 1