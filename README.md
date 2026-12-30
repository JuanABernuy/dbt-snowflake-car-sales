# dbt-snowflake-car-sales

Proyecto de práctica de un curso de dbt, usando **dbt + Snowflake** para modelar datos de ventas de coches.

## Estructura del proyecto

| Capa | Modelo | Descripción |
|---|---|---|
| Staging | `stg_sales_data_202p` | Convierte tipos y filtra las ventas posteriores al 01/01/2020 (tabla) |
| Processing | `psg_monthly_sales_make` | Ventas mensuales por vendedor y marca (incremental, merge) |
| Mart | `dim_carmake`, `dim_saleperson`, `fct_monthly_sales` | Modelo en estrella para el reporting de ventas (vistas) |

## Conceptos trabajados

- Sources, `ref()` y materializaciones
- Modelos incrementales
- Jinja y macros
- Tests genéricos y singulares
- Snapshots (histórico de vendedores)
- Analyses (pivots y unión de ventas regionales)

## Cómo ejecutarlo

Requisitos: una cuenta de Snowflake, `dbt-snowflake`, un perfil `default` en `profiles.yml` y las tablas de origen en `DATABOOSTERS.PUBLIC`.

```bash
dbt debug   # comprueba la conexión
dbt build   # ejecuta modelos, tests y snapshots
```
