-- Este test PASA si esta consulta devuelve CERO filas.
-- Selecciona cualquier registro de la tabla de hechos donde las metricas clave sean negativas

select
    DDATE,
    ID_SALESPERSON,
    ID_CARMAKE,
    TOTALSALE,
    TOTALCOM
from {{ref('fct_monthly_sales')}}
where TOTALSALE < 0 or TOTALCOM < 0