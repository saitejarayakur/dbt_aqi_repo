{{ 
    config(
        materialized = 'dynamic_table',
        target_lag = 'downstream',
        snowflake_warehouse = 'TRANSFORM_WH',
        refresh_mode = 'INCREMENTAL'
    ) 
}}

with lastest_record as (
    select 
        index_record_ts,
        json_data,
        record_count,
        json_version,
        _stg_file_name,
        _stg_file_load_ts,
        _stg_file_md5 ,
        _copy_data_ts,
        row_number() over( partition by index_record_ts order by _stg_file_load_ts desc) as rn
    from {{ source('1_staging', 'RAW_AQI') }}
    where index_record_ts is not null
), final_data as(
    select * from lastest_record where rn = 1
)
    select 
        index_record_ts,
        f.value:country::text as country,
        f.value:state::text as state,
        f.value:city::text as city,
        f.value:station::text as station,
        f.value:latitude::number(12,7) as latitude,
        f.value:longitude::number(12,7) as longitude,
        f.value:pollutant_id::text as pollutant_id,
        f.value:pollutant_max::text as pollutant_max,
        f.value:pollutant_min::text as pollutant_min,
        f.value:pollutant_avg::text as pollutant_avg,
        _stg_file_name,
        _stg_file_load_ts,
        _stg_file_md5 ,
        _copy_data_ts
    from final_data,
    lateral flatten (input => json_data:records) f

    