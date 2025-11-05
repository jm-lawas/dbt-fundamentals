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

cust_satisfaction as (
    select
        customer_email,
        {{ parse_date("survey_date") }} as survey_date,
        satisfaction_score
    from {{ ref('stg_sheets__customer_survey_responses') }}
),

customer_metrics as (
    select
        customer_id,
        count(*) as count_orders,
        min(ordered_at) as first_order_at,
        max(ordered_at) as most_recent_order_at,
        avg(delivery_time_from_collection) as average_delivery_time_from_collection,
        avg(delivery_time_from_order) as average_delivery_time_from_order,
        {% for duration in [30, 60, 90] -%}
        count_if(ordered_at > current_date() - {{duration}}) as count_orders_last_{{duration}}_days{{- ',' if not loop.last }}
            {# {% if not loop.last %}
                ,
            {% endif %} #}
        {%- endfor %}
    from orders
    group by 1

),

joined as (
    select
        customers.*,
        coalesce(customer_metrics.count_orders,0) as count_orders,
        customer_metrics.first_order_at,
        customer_metrics.most_recent_order_at,
        customer_metrics.average_delivery_time_from_collection,
        customer_metrics.average_delivery_time_from_order,
        {% for duration in [30, 60, 90] %}
            customer_metrics.count_orders_last_{{duration}}_days
            {% if not loop.last %}
                ,
            {% endif %}
        {% endfor %}
    from customers
    left join customer_metrics on (
        customers.customer_id = customer_metrics.customer_id
    )
),

customer_satisfaction_data as (
    select
        joined.*,
        cust_satisfaction.satisfaction_score,
        cust_satisfaction.survey_date
    from joined
    left join cust_satisfaction
    on joined.email = cust_satisfaction.customer_email
)

select
    *
from customer_satisfaction_data