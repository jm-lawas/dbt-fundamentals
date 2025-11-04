with source as (
    select 
        * 
    from {{ source('sheets', 'customer_survey_responses') }}
)

select *
replace ( 
    {{ parse_date("survey_date") }} as survey_date
)
from source