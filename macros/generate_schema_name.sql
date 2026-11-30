{% macro generate_schema_name(custom_schema_name, node) %}

    {{ log("Model Name: " ~ node.name, info=true) }}

    {{ log("Resource Type: " ~ node.resource_type, info=true) }}

    {% if custom_schema_name is none %}
        {{ target.schema }}
    {% else %}
        {{ custom_schema_name | trim }}
    {% endif %}
    
{% endmacro %}