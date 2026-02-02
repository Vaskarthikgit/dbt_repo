{{ config(
    materialized='incremental',
    unique_key='eid'
) }}

SELECT
    eid,
    ename,
    nvl(dob,current_date()) as dob,
    (case when nvl(salary,0)<=0 then 10000 else salary end) as salary,
    current_timestamp() as updated_at
FROM {{ source('dev2', 'tr_stg_customer') }}

{% if is_incremental() %}
-- Only load rows that are new or updated since the last run
WHERE updated_at > (SELECT MAX(updated_at) FROM {{ this }})
{% endif %}
