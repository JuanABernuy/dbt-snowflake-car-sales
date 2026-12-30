select
    {{dbt_utils.generate_surrogate_key(['CARMAKE', 'SALESPERSON'])}} as ID
FROM {{ ref('psg_monthly_sales_make')}}