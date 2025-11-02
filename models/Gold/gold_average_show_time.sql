{{
    config(
        materialized = 'view'
    )
}}
SELECT show_type, AVG(CAST(REPLACE(duration, ' min', '') AS INTEGER)) AS average_duration
FROM {{ ref('silver_ott') }}
GROUP BY show_type
HAVING show_type = 'Movie'
