{{
    config(
        materialized = 'view'
    )
}}
SELECT CASE WHEN country IS NULL THEN 'Not available'
       ELSE country END AS country,
       COUNT(show_id) AS total_TV_shows
FROM {{ ref('silver_ott')}}
GROUP BY country