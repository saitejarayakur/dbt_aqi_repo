{% macro create_ddl_2() %}

    {% set env_name = target.name %}
    {% set database_name = target.database %}



    {% set sql %}

    use role sysadmin;

    use database {{ database_name }};
    use schema {{ database_name }}.STAGE_SCH;
    use warehouse ADHOC_WH;

    create stage if not exists {{ database_name }}.STAGE_SCH.raw_stg
    directory = ( enable = true)
    comment = 'all the air quality raw data will store in this internal stage location';


    create file format if not exists {{ database_name }}.STAGE_SCH.json_file_format 
    type = 'JSON'
    compression = 'AUTO' 
    comment = 'this is json file format object';

    {% endset %}
    {% do run_query(sql) %}

    {{ log("Stage and file format created successfully!", info=true) }}
  
{% endmacro %}