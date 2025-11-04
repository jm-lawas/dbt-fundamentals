{# asd = jinja comment #}
{% for item in ['apple','banana'] %}
    {{ item }} asd
{% endfor %}


{% if target.name == 'prd' %}
    limit 100
{% endif %}


select
{% for item in ['column_1','column_2'] %}
    {{ item }}
    {% if not loop.last %}
        ,
    {% endif %}

{% endfor %}

{# compile the code #}
select order_id,
    {% for t in ['tax','product','shipping','adjustments'] %}
        sum(case when type = '{{t}}' then amount end) as {{t}}_amount
        {%- if not loop.last %}
        ,
    {% endif %}
    {%- endfor %}
from orders

