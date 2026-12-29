{{ config(tags=['dash_sales_bi'])}}

select
    rank() over (order by salesperson) as ID_SALESPERSON,
    salesperson
from {{ ref( "psg_monthly_sales_make")}}
group by salesperson