-- models/intermediate/marketing/int_marketing__customer_order_stats.sql

with orders as (

    select * from {{ ref('orders') }}

),

customer_order_stats as (

    select
        customer_id,

        {% for status in ['ordered', 'pending', 'cancelled', 'delivered'] %}

            sum(case when order_status = '{{ status }}' then 1 else 0 end) as orders_{{ status }},

        {% endfor %}

        count(*) as orders_total,
        round(avg(total_amount), 2) as avg_order_amount
    from orders
    group by 1

)

select * from customer_order_stats