{%  macro refresh_dynamic_table(relation) %}
ALTER DYNAMIC TABLE {{ relation }} refresh;
{% endmacro %}

-- {{ refresh_dynamic_table( ref('dm_events_daily')) }}