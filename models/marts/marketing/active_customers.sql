{{ config(materialized='table')}}

select
    c.customer_id
    ,c.first_name
    ,c.last_name
    ,order_stats.* EXCLUDE customer_id

from {{ ref('customers') }} as c
inner join {{ ref('int_marketing__customer_order_stats') }} as order_stats
on order_stats.customer_id = c.customer_id
