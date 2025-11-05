with orders as (
  select 
    *
  from {{ ref('stg_ecomm__orders') }}
),

deliveries as (
  select
    *
  from {{ ref('stg_ecomm__deliveries') }}
),

-- common parctise: importing all the models needed, then start transformations
-- would be possible to do the following transformation in the step bevore

deliveries_filtered as (
  select 
    *
  from deliveries
  where delivery_status = 'delivered'
),

-- table as prefix to the columns
joined as (
  select
    orders.order_id,
    orders.customer_id,
    orders.ordered_at,
    orders.order_status,
    orders.total_amount,
    orders.store_id,
    datediff('minutes', orders.ordered_at, deliveries_filtered.delivered_at) as delivery_time_from_order,
    datediff('minutes', deliveries_filtered.picked_up_at, deliveries_filtered.delivered_at) as delivery_time_from_collection
  from orders
  left join deliveries_filtered on (orders.order_id = deliveries_filtered.order_id)
  -- Alternatively, you can use the following syntax:
  -- left join deliveries_filtered using (order_id)
)

select
  *
from joined