with source as (
  select
    *
  from {{ source('ecomm', 'customers') }}
),

renamed as (
  select
    id as customer_id,
    first_name,
    last_name,
    email,
    address,
    Phone_number,
    created_at
  from source
),

final as (
  select
    *
  from renamed
)

select
  *
from final