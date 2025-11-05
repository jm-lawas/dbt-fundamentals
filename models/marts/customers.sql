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

surveys as (
    select * 
    from {{ ref('stg_sheets__customer_survey_responses') }}
),

customer_metrics as (
    select
        customer_id as customer_id_metrics,
        coalesce(count(*),0) as count_orders,
        min(ordered_at) as first_order_at,
        max(ordered_at) as most_recent_order_at
        ,avg(delivery_time_from_collection) as average_delivery_time_from_collection
        ,avg(delivery_time_from_order) as average_delivery_time_from_order

        {# {{count_orders([30,90,360])}} #}
        {% for duration in [30,90,360] %}
            ,count_if(ordered_at > current_date() - {{duration}}) as count_orders_last_{{duration}}_days
        {% endfor %}
        --,count_if(ordered_at > current_date() - 30) as count_orders_last_30_days
    from orders
    group by 1

),

joined as (
    select
        customers.*,
        customer_metrics.* EXCLUDE customer_id_metrics
        ,surveys.survey_date
        ,satisfaction_score
    from customers
    left join customer_metrics on (
        customers.customer_id = customer_metrics.customer_id_metrics
    )
    left join surveys
    on surveys.customer_email = customers.email
)

select
    *
from joined
