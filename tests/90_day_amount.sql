with orders as (
    select
    count(*) as order_count
   
    from {{ ref('orders') }}
),

sum_order_90_days as (
    select 
    sum(count_orders_last_90_days) as days_sum_90

    from {{ ref('customers') }}
)

select
    *
    from orders cross join sum_order_90_days where order_count < days_sum_90
