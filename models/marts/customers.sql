{% set days = [30,90,360]%}


with orders as (
    select 
        *
    from {{ ref('orders') }}
), 

customers as (
    select
        *
    from {{ ref('stg_ecomm__customers') }}
),

survey as (
    select *
    from {{ ref('stg_sheets__customer_survey_responses') }}
),

customer_metrics as (
    select
        customer_id,
        count(*) as count_orders,
        min(ordered_at) as first_order_at,
        max(ordered_at) as most_recent_order_at,
        avg(delivery_time_from_order) as average_delivery_time_from_order,
        avg(delivery_time_from_collection) as average_delivery_time_from_collection,
        {% for i in days %}
            count_if(ordered_at > current_date() - {{i}}) as count_orders_last_{{i}}_days {{- ',' if not loop.last}}
        {% endfor %}
    from orders
    group by 1

),

joined as (
    select
        customers.*,
        coalesce(customer_metrics.count_orders,0) as count_orders,
        customer_metrics.first_order_at,
        customer_metrics.most_recent_order_at,
        customer_metrics.average_delivery_time_from_order,
        customer_metrics.average_delivery_time_from_collection,
        survey_date,
        satisfaction_score,
        {% for i in days %}
            customer_metrics.count_orders_last_{{i}}_days {{- ',' if not loop.last}}
        {% endfor %}
    from customers
    left join customer_metrics on (
        customers.customer_id = customer_metrics.customer_id
    )
    left join survey on (
        survey.customer_email = customers.email
    )
)

select
    *
from joined
