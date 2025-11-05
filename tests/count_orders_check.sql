with orders_total as (
    select count(order_id) as totalorders
    from {{ ref('orders') }}
)

select 
sum(count_orders_last_90_days) as d90dayorders,max(t.totalorders)
from
{{ ref('customers') }}
left join orders_total t
on 1 = 1
group by 'abc'
having sum(count_orders_last_90_days) > max(t.totalorders)