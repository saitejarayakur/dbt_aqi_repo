
{% macro log_test_results(results) %}

    {% if execute %}

        {% set rows = [] %}

        {% for result in results %}

            {% if result.node.resource_type == 'test' %}

                {% set test_name = result.node.name
                    | replace("'", "''") %}

                {% set status = result.status
                    | string | replace("'", "''") %}

                {% set failures = result.failures
                    if result.failures is not none else 0 %}

                {% set test_type =
                    result.node.test_metadata.name
                    if result.node.test_metadata is defined
                    and result.node.test_metadata
                    else 'singular' %}

                {% set ns = namespace(model_name='N/A') %}

                {% for dep in result.node.depends_on.nodes %}
                    {% if ns.model_name == 'N/A'
                        and (dep.startswith('model.')
                        or dep.startswith('source.')) %}

                        {% set ns.model_name = dep.split('.')[-1] %}

                    {% endif %}
                {% endfor %}

                {% set model_name = ns.model_name
                    | replace("'", "''") %}

                {% set row %}
                    (
                        '{{ invocation_id }}',
                        '{{ test_name }}',
                        '{{ test_type }}',
                        '{{ model_name }}',
                        '{{ status }}',
                        {{ failures | int }},
                        CURRENT_TIMESTAMP()
                    )
                {% endset %}

                {% do rows.append(row) %}

            {% endif %}

        {% endfor %}

        {% if rows | length > 0 %}

            {% set sql %}

                INSERT INTO
                HR_ANALYTICS.DBT_AUDIT.DATA_QUALITY_AUDIT
                (
                    RUN_ID,
                    TEST_NAME,
                    TEST_TYPE,
                    MODEL_NAME,
                    TEST_STATUS,
                    FAILURE_COUNT,
                    EXECUTED_AT
                )
                VALUES
                {{ rows | join(',') }}

            {% endset %}

            {% do run_query(sql) %}

        {% endif %}

    {% endif %}

{% endmacro %}
