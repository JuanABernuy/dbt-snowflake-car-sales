{%- set channels_to_pivot = get_distinct_values_simplified(
    table_relation = source("raw-bi-car", "MARKETING_PIVOTED_PERFORMANCE"),
    column_name = 'CHANNEL_NAME'
) -%}

{%- set metrics_to_pivot = get_distinct_values_simplified(
    table_relation = source("raw-bi-car", "MARKETING_PIVOTED_PERFORMANCE"),
    column_name = 'METRIC_NAME'
) -%}

select 
    campaign_id, 
    report_date, 
    {% for channel in channels_to_pivot -%}
        {% for metric in metrics_to_pivot -%}
            sum(
                case 
                    when CHANNEL_NAME = '{{ channel }}' and metric_name = '{{ metric }}' 
                    then metric_value 
                    else 0 
                end
            ) as {{ channel.lower().replace(' ', '_') }}_{{ metric.lower().replace(' ', '_') }}
            {%- if not loop.last %}, {% endif %}
        {%- endfor %}
        {%- if not loop.last %}, {% endif %}
    {%- endfor %}

from {{ source("raw-bi-car", "MARKETING_PIVOTED_PERFORMANCE") }} 
group by campaign_id, report_date 
order by campaign_id, report_date
