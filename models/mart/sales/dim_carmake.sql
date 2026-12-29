{{ config(tags=['dash_sales_bi'])}}

select
    rank() over (order by CARMAKE) as ID_CARMAKE,
    CARMAKE
from {{ ref( "psg_monthly_sales_make")}}
group by CARMAKE