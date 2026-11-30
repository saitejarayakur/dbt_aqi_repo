{{
  config(
    materialized = 'dynamic_table',
    target_lag = '30 min',
    snowflake_warehouse = 'TRANSFORM_WH',
    refresh_mode = 'INCREMENTAL'
    )
}}

select 
*
from {{ ref('clean_transposed_aqi_data') }}