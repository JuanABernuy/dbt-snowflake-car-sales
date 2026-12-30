{{ config(tags=['dash_sales_bi'])}}

select
    {{generate_id('CARMAKE')}} as ID_CARMAKE,
    CARMAKE
from {{ ref( "psg_monthly_sales_make")}}
group by CARMAKE