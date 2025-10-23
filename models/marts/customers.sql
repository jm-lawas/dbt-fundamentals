
with orders as (
    select
        *
    from {{ ref('orders') }}
), 

customer_metrics as (
    {% set days = [30, 90, 360] %}
   
    select
        customer_id,
        count(*) as count_orders,        
        min(ordered_at) as first_order_at,
        max(ordered_at) as most_recent_order_at, 
        avg(delivery_time_from_order) as average_delivery_time_from_order,
        avg(delivery_time_from_collection) as average_delivery_time_from_collection,
        {% for day in days %}
        count_if(ordered_at > current_date() - {{ day }} ) as count_orders_last_{{ day }}_days,
        {% endfor %}
    from orders
    group by 1

),

customers as (
select * from
{{ ref('stg_ecomm__customers') }}
),

customer_survey as (
    select * from 
    {{ref("stg_sheets__customer_survey_responses")}}
),

joined as (
    select
        customers.*,
        coalesce(customer_metrics.count_orders,0) as count_orders,
        customer_metrics.first_order_at,
        customer_metrics.most_recent_order_at,
        customer_metrics.average_delivery_time_from_collection,
        customer_metrics.average_delivery_time_from_order,
        customer_survey.survey_date,
        customer_survey.satisfaction_score,
        {% for day in days %}
        count_orders_last_{{ day }}_days,
        {% endfor %}

    from customers
    left join customer_metrics on (
        customers.customer_id = customer_metrics.customer_id)
    left join customer_survey on (
        customers.email = customer_survey.customer_email)

)

select
    *
from joined
