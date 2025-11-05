-- models/marts/marketing/active_customers.sql
with customers as (

    select * from {{ ref('customers') }}

),

customer_order_stats as (

    select * from {{ ref('int_marketing__customer_order_stats') }}

),

joined as (

    select
        customer_order_stats.* exclude (customer_id),
        customers.customer_id,
        customers.first_name,
        customers.last_name
    from customers
    inner join
        customer_order_stats
        on customers.customer_id = customer_order_stats.customer_id

)

select * from joined
