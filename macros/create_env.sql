{% macro create_env() %}

    {% set env_name = target.name | upper %}
    {% set database_name = target.database | upper %}

    {{ log("Current Environment: " ~ env_name, info = true) }}
    {{ log("Target Database: " ~ database_name, info = true) }}

    {% set sql %}

    CREATE DATABASE IF NOT EXISTS {{ database_name }};

    CREATE SCHEMA IF NOT EXISTS {{ database_name }}.STAGE_SCH;

    CREATE SCHEMA IF NOT EXISTS {{ database_name }}.CLEAN_SCH;

    CREATE SCHEMA IF NOT EXISTS {{ database_name }}.CONSUMPTION_SCH;

    CREATE SCHEMA IF NOT EXISTS {{ database_name }}.PUBLISH_SCH;

    {% endset %}
    {% do run_query(sql) %}

    {{ log("Environment " ~ env_name, info = true) }}
    {{ log("Database Created " ~ database_name, info = true) }}


{% endmacro %}