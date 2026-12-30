{%-
    set regional_sales_sources = [
        'REGIONAL_SALES_NA',
        'REGIONAL_SALES_EU',
        'REGIONAL_SALES_APAC'
    ]
-%}

{%-
    set core_columns = [
        'ORDER_ID',
        'ORDER_DATE',
        'CUSTOMER_ID',
        'PRODUCT_ID',
        'QUANTITY',
        'TOTAL_AMOUNT'
    ]
-%}

{% for sales_source_relation in regional_sales_sources%}

select
    '{{sales_source_relation}}' as source_region_table,
    {% for column_name in core_columns %}
    {{column_name}}
    {%- if not loop.last %}, {% endif %}
    {% endfor %}
from {{source("raw-bi-car", sales_source_relation)}}
{% if not loop.last %}

UNION ALL

{% endif %}
{% endfor %}