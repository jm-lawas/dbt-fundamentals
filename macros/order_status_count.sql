{% macro order_status_count(order_status_list) %}
    {% for order_status in order_status_list %}
    count_if(order_status = '{{order_status}}') as orders_{{order_status}}
    {% if not loop.last %},{%endif%}
    {% endfor %}
{% endmacro %}
