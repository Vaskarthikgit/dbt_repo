{% macro alter_employee_table() %}
    {% set sql %}
        create or replace procedure p_migration()
        returns varchar
        language sql
        as
        declare 
            v_count numeric default 0;
        begin
            select count(*) into :v_count from employee_err;
            return v_count;
        end;
    {% endset %}
    {{ run_query(sql) }}
{% endmacro %}
