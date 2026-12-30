{% set target_makes = ["Toyota", "Ford", "Chevrolet", "Honda", "Nissan"] %}

SELECT
    DDATE,
    SALESPERSON,
    {% for make in target_makes %}
    sum(case when carmake = '{{make}}' then TOTALSALE ELSE 0 END) sales_{{make | lower}}{% if not loop.last %} , {%endif%}
    {% endfor %}
FROM {{ref("psg_monthly_sales_make")}}
group by DDATE, SALESPERSON