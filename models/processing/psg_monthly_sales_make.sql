{{
    config(
        materialized = 'table',
        tags = ['processing', 'sales','carmake']
    )
}}

select 
    DATE_TRUNC('MONTH', DDATE) as DDATE,
    SALESPERSON,
    CARMAKE,
    SUM(SALEPRICE - COMNEA) AS TOTALSALE,
    SUM(COMNEA) AS TOTALCOM
from {{ ref("stg_sales_data_202p") }}
group by DATE_TRUNC('MONTH', DDATE), SALESPERSON, CARMAKE