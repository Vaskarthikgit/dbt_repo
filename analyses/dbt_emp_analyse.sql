select pd.eid, pd.ename
from {{ ref('dbt_employee') }} pd
inner join {{ ref('dbt_employee_err') }} err 
on pd.eid = err.eid