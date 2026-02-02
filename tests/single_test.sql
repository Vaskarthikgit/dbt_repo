select ename 
from {{ ref('dbt_employee') }}
where eid >= 2064