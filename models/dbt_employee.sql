{% if var('v_eid')<1 %}
    {{ exceptions.raise_compiler_error('EID value is less than zero') }}
{% endif %}

--select eid, ename from {{ source('dev', 'epd') }} where eid = {{var('v_eid')}}
select eid, ename, {{ get_currentdate() }} as run_date 
from testdb.testsch.employee_err 
where eid = {{var('v_eid')}}