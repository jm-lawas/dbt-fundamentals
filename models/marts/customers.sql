with
customer_survey_responses as (
    select *
    from {{ ref('stg_sheets__customer_survey_responses') }}
),

customers as (
    select *
    from {{ ref('stg_ecomm__customers') }}
),

orders as (
    select *
    from {{ ref('orders') }}
),

customer_metrics as (
    select
        customer_id,
        count(*) as count_orders,
        min(ordered_at) as first_order_at,
        max(ordered_at) as most_recent_order_at,
        avg(delivery_time_from_order) as average_delivery_time_from_order,
        avg(delivery_time_from_collection)
            as average_delivery_time_from_collection,
        {% for delta in [30, 90, 360] %}
            count_if(ordered_at > current_date() - {{ delta }})
                as count_orders_last_{{ delta }}_days
            {% if not loop.last %}
                ,
            {% endif %}
        {% endfor %}
    from orders
    group by 1

),

joined as (
    select
        customers.*,
        coalesce(customer_metrics.count_orders, 0) as count_orders,
        customer_metrics.first_order_at,
        customer_metrics.most_recent_order_at,
        customer_metrics.average_delivery_time_from_order,
        customer_metrics.average_delivery_time_from_collection,
        {% for delta in [30, 90, 360] %}
            customer_metrics.count_orders_last_{{ delta }}_days
            {% if not loop.last %}
                ,
            {% endif %}
        {% endfor %},
        customer_survey_responses.survey_date,
        customer_survey_responses.satisfaction_score
    from customers
    left join customer_metrics
        on (
            customers.customer_id = customer_metrics.customer_id
        )
    left join customer_survey_responses on (
        customers.email = customer_survey_responses.customer_email
    )
)

select *
from joined
