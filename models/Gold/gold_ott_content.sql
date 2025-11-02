{{
    config(
        materialized = 'view'
    )
}}

SELECT 
    release_year,
    ott_source,
    ott_show_id,
    show_id,
    show_type,
    title,
    director,
    country,
    date_added_dt,
    rating,
    duration,
    listed_in
FROM {{ ref("silver_ott")}}