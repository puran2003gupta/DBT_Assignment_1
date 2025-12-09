{% macro bowling_average(runs_conceded_expr, wickets_expr) %}
    case 
        when {{ wickets_expr }} = 0 then null
        else ({{ runs_conceded_expr }}::float / {{ wickets_expr }})
    end
{% endmacro %}
