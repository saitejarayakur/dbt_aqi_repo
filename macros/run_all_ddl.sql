{% macro run_all_ddl () %}

    {{ create_env() }}
    {{ create_ddl_1() }}
    {{ create_ddl_2() }}

    {{log("All ddls processed", info = true)}}
{% endmacro %}