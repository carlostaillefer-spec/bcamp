{% macro demo_borrar_pedidos(desde='1998-07-01') %}
    {% set sql %}
        delete from {{ ref('stg_tpch__orders') }}
        where order_date >= '{{ desde }}'
    {% endset %}
    {% do run_query(sql) %}
    {{ log("Borrados los pedidos desde " ~ desde, info=True) }}
{% endmacro %}