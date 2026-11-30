{% macro prominent_index(pm25,pm10,so2,no2,nh3,co,o3) %}

    {% set values = [pm25,pm10,so2,no2,nh3,co,o3] %}
    {% set ns = [] %}

    {% for val in values %}
        {% set val = val | float(default=0) %}
        {% do ns.append(val) %}
    {% endfor %}

    {% set variables = {
        'PM25':ns[0],
        'PM10':ns[1],
        'SO2': ns[2],
        'NO2': ns[3],
        'NH3': ns[4],
        'CO':  ns[5],
        'O3':  ns[6]
    } %}

    {% set max_variable = variables | dictsort(by='value', reverse=true) %}

    {{ return(max_variable[0][0]) }}

{% endmacro %}