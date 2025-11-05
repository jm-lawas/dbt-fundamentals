{{config(materialized="ephemeral")}}

select
    customer_id
    ,count(order_id) as order_count_total
    ,avg(total_amount) as avg_total_amount
    {%- for order_status in ['ordered','pending','cancelled','delivered'] %}
    ,SUM(CASE WHEN order_status = '{{order_status}}' THEN 1 ELSE 0 END) as orders_{{order_status}}
    {%- endfor %}
from {{ref('orders')}}
group by
    customer_id
