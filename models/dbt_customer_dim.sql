{{ config(
            materialized = 'incremental',
            unique_key = 'custid'
        )
 }}

 select * from {{ source('dev2', 'tr_customer_dim') }}
 
