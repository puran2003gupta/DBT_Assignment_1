{% macro batting_average(total_runs_expr, dismissals_expr) %}
    case 
        when {{ dismissals_expr }} = 0 then null
        else ({{ total_runs_expr }}::float / {{ dismissals_expr }})
    end
{% endmacro %}