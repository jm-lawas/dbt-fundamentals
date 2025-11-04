with orders as (
    select
        count(*) as all_orders
    from {{ ref('orders') }}
),

days_90 as (
    select
        sum(count_orders_last_90_days) as count_90_days
    from {{ ref('customers') }}
),

joined as (
    select *
    from orders
    cross join days_90
    where days_90.count_90_days > orders.all_orders
)

select * from joined
