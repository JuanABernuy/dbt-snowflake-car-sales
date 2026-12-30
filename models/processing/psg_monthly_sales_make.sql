{# Append: Problema de duplicados, ante  pequeños cambios en las filas#}
{# Merge: Mayor coste de computación, filtra por where y busca por keys, para evitar duplicados#}
{# Delete + Insert: Elimina de la tabla de destino con el where usando las unique keys de referencia para eliminar las filas o registros que coinciden y luego las inserta#}
{# Insert Overwrite: Selecciona los registros filtrado por el where (usando particiones), en la tabla destino se eliminar los record de la partición y se sobrescriben #}


{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'merge',
        unique_key = ['DDATE','SALESPERSON','CARMAKE'],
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
{% if is_incremental() %}
    -- Filtra solo los eventos desde la última ejecución
    where DDATE > (select max(DDATE) from {{this}})
{% endif %}
group by DATE_TRUNC('MONTH', DDATE), SALESPERSON, CARMAKE