{% macro director_name(director) %}
   CONCAT('D.', {{director}})
{% endmacro %}    