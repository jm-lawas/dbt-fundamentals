with customer_details as (
    select
        customer_id,
        first_name,
        last_name
    from {{ ref('customers') }}
),

customer_order_stats as (
select * from {{ ref('int_marketing__customer_order_stats') }})

select
    cd.first_name,
    cd.last_name,
    cos.*
from customer_details as cd
inner join customer_order_stats as cos
    on cd.customer_id = cos.customer_id