{{
    config(
        materialized='ephemeral'
    )
}}
{% set status=['ordered', 'pending', 'cancelled', 'delivered'] %}

with orders as (
    select *
    from {{ ref('stg_ecomm__orders') }}
),

customer_order_stats as ( 
    select 
        customer_id,
        {% for item in status %}
            sum(case when order_status = '{{item}}' then 1 
            else 0
            end) as orders_{{item}},
        {% endfor %}
        count(*) as orders_total,
        round(avg(total_amount),2) as avg_order_amount
    from {{ ref('stg_ecomm__orders') }}
    group by 1
),

joined as ( 
    select
    customer_id,
    customer.first_name,
    customer.last_name,
    {% for item in status %}
        customer_order_stats.orders_{{item}},
    {% endfor %}
    customer_order_stats.orders_total,
    customer_order_stats.avg_order_amount
    from {{ ref('stg_ecomm__customers') }} as customer
    left join customer_order_stats using (customer_id)
)

select * 
from joined