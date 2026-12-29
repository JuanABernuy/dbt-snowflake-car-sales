{{ config(tags=['dash_sales_bi'])}}

select
    DATE_TRUNC('MONTH', DDATE) as DDATE,
    ID_SALESPERSON,
    ID_CARMAKE,
    SUM(SALEPRICE - COMNEA) AS TOTALSALE,
    SUM(COMNEA) AS TOTALCOM
from {{ref("psg_monthly_sales_make")}} as psgm
left join {{ref("dim_carmake")}} as dimcm on psgm.carmake = dimcm.carmake
left join {{ref("dim_saleperson")}} as dimsp on psgm.salesperson = dimsp.salesperson
