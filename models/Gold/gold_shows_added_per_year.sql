
{{
    config(
        materialized = 'view'
    )
}}
WITH gold_movies_added_per_year AS (
    SELECT EXTRACT(YEAR FROM date_added_dt) as year_added, COUNT(ott_show_id) AS total_movies
    FROM {{ ref('silver_ott')}}
    WHERE show_type = 'Movie'
    GROUP BY EXTRACT(YEAR FROM date_added_dt)
),

gold_tv_shows_per_year AS (
    SELECT EXTRACT(YEAR FROM date_added_dt) AS year_added, COUNT(ott_show_id) AS total_TV_shows
    FROM {{ ref('silver_ott')}}
    WHERE show_type = 'TV Show'
    GROUP BY EXTRACT(YEAR FROM date_added_dt)
)

SELECT COALESCE(gold_movies_added_per_year.year_added, gold_tv_shows_per_year.year_added) as year_added,
    gold_movies_added_per_year.total_movies,
    gold_tv_shows_per_year.total_TV_shows
FROM gold_movies_added_per_year
FULL OUTER JOIN gold_tv_shows_per_year
   ON gold_movies_added_per_year.year_added = gold_tv_shows_per_year.year_added
ORDER BY year_added DESC

