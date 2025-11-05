{%- macro parse_date(date_col) -%}
    -- Parse dates
    coalesce(
    try_to_date({{date_col}}, 'MM/DD/YY'),
    try_to_date({{date_col}}, 'MM/DD/YYYY'),
    try_to_date({{date_col}}, 'YYYY-MM-DD')
    )
{%- endmacro -%}