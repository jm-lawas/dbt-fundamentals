with orders as (
    select *
    from {{ ref('orders') }}
    
), 

survey as (
    select * from {{ ref('stg_sheets__customer_survey_responses') }}
),

customers as (
    select
        *
    from {{ ref('stg_ecomm__customers') }}
),

customer_metrics as (
    select
        customer_id,
        count(*) as count_orders,
        min(ordered_at) as first_order_at,
        max(ordered_at) as most_recent_order_at,
        avg(delivery_time_from_order) as average_delivery_time_from_order,
        avg(delivery_time_from_collection) as average_delivery_time_from_collection
        {% for days in [30, 90, 360] %}
            ,count_if(ordered_at > current_date() - {{days}}) as count_orders_last_{{days}}_days
        {% endfor %}
        
        
    from orders
    group by 1

),

joined as (
    select
        customers.* exclude customer_id,
        customer_metrics.*,
        survey.survey_date,
        survey.satisfaction_score
    from customers
    left join customer_metrics on (
        customers.customer_id = customer_metrics.customer_id
        
    )
    left join survey on (survey.customer_email = customers.email)
)

select
    *
from joined
