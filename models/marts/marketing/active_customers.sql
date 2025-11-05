{{
    config(
        materialized='table'
    )
}}

with orders_status as (
    select
        *
    from {{ ref('int_marketing__customer_order_stats') }}
), 

customers as (
    select
        *
    from {{ ref('customers') }}
),

joined as (
    select
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    orders_status.* exclude (customer_id),
    from customers
    inner join orders_status using(customer_id)
)

select
    *
from joined