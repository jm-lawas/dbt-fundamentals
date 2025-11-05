
    select
        customer_id,
        {% for status in ['ordered', 'pending', 'cancelled', 'delivered'] %}
        count(case when order_status = '{{ status }}' then 1 end) as orders_{{ status }},
        {% endfor %}
        count(*) as orders_total,
        round(avg(total_amount), 2) as avg_order_amount
    from {{ ref('orders') }}
    group by customer_id

