
{% macro create_ddl_1() %}

    {% do run_query("USE ROLE SYSADMIN") %}

    {% do run_query("
        CREATE WAREHOUSE IF NOT EXISTS LOAD_WH
        COMMENT = 'This is load warehouse for loading all JSON files'
        WAREHOUSE_SIZE = 'MEDIUM'
        AUTO_RESUME = TRUE
        AUTO_SUSPEND = 60
        ENABLE_QUERY_ACCELERATION = FALSE
        WAREHOUSE_TYPE = 'STANDARD'
        MIN_CLUSTER_COUNT = 1
        MAX_CLUSTER_COUNT = 1
        SCALING_POLICY = 'STANDARD'
        INITIALLY_SUSPENDED = TRUE
    ") %}

    {% do run_query("
        CREATE WAREHOUSE IF NOT EXISTS TRANSFORM_WH
        COMMENT = 'This is ETL warehouse for all loading activity'
        WAREHOUSE_SIZE = 'X-SMALL'
        AUTO_RESUME = TRUE
        AUTO_SUSPEND = 60
        INITIALLY_SUSPENDED = TRUE
    ") %}

    {% do run_query("
        CREATE WAREHOUSE IF NOT EXISTS STREAMLIT_WH
        COMMENT = 'This is Streamlit virtual warehouse'
        WAREHOUSE_SIZE = 'X-SMALL'
        AUTO_RESUME = TRUE
        AUTO_SUSPEND = 600
        INITIALLY_SUSPENDED = TRUE
    ") %}

    {% do run_query("
        CREATE WAREHOUSE IF NOT EXISTS ADHOC_WH
        COMMENT = 'This is adhoc warehouse for development activities'
        WAREHOUSE_SIZE = 'X-SMALL'
        AUTO_RESUME = TRUE
        AUTO_SUSPEND = 60
        INITIALLY_SUSPENDED = TRUE
    ") %}

    {{ log("All warehouses created successfully!", info=true) }}

{% endmacro %}
