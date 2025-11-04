with orders as (
    select
        *
    from {{ ref('stg_ecomm__orders') }}
), 

customers as (
    select
        *
    from {{ ref('stg_ecomm__customers') }}
),

sheets_customer_survey as (
select * 

from {{ ref('stg_sheets__customer_survey_responses') }}

),

customer_metrics as (
    select
        customer_id,
        count(*) as count_orders,
        min(ordered_at) as first_order_at,
        max(ordered_at) as most_recent_order_at,
        {% for days in [30,90,360] %}
    count_if(ordered_at > current_date() - {{ days }}) as count_orders_last_{{ days }}_days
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
        coalesce(customer_metrics.count_orders,0) as count_orders,
        customer_metrics.first_order_at,
        customer_metrics.most_recent_order_at,
        sheets_customer_survey.survey_date,
        sheets_customer_survey.satisfaction_score,
        customer_metrics.count_orders_last_90_days
        
    from customers
    left join customer_metrics on (
        customers.customer_id = customer_metrics.customer_id
    )
 left join sheets_customer_survey on (
        customers.email = sheets_customer_survey.customer_email
    )
)


select
    *
from joined
