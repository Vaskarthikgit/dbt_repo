{% macro test_check_value(model, column_name) %}
    select 'Invalid User ID Found'
    from {{ model }}
    where {{ column_name }} = {{ var('v_eid') }}
{% endmacro %}

{% macro get_currentdate()%}
    {{ return("current_date") }}
{% endmacro %}