{% snapshot tr_cust_dim_hist %}
    {{
        config( 
            unique_key = 'custid',
            strategy = 'check',
            check_cols = 'all'
        )
    }}

     select * from {{ source('dev2', 'tr_customer_dim') }}
{% endsnapshot %}
