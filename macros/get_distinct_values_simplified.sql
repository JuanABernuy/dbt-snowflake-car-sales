{% macro get_distinct_values_simplified(table_relation,column_name)%}
    {% set query_text %}
        select distinct {{adapter.quote(column_name)}} from {{table_relation}} order by 1
    {% endset %}
    
    {% set results = run_query(query_text) %}

    {% if execute %}
     {#Convierte la columna de resultados en una lista de python#}
        {% set distinct_values = results.columns[0].values() %}
    {% else %}
        {# Durante el parseo, no hay resultados reale, devuelve una lista vacia #}
        {% set distinct_values = [] %}
    {% endif %}
    {{return(distinct_values)}}
{% endmacro %}