{{
    config(
        materialized = 'incremental',
        unique_key = 'ott_show_id',
        incremental_strategy = 'delete+insert'
    )
}}

WITH silver_amazon_prime_clean_cte as (
    SELECT 
        'amazon_prime' as ott_source,
        CONCAT('amzprm_', show_id) as ott_show_id,
        show_id,
        show_type,
        title,
        {{director_name('director')}} as director,
        country,
        date_added,
        to_date(date_added, 'Month DD, YYYY') as date_added_dt,
        release_year,
        rating,
        duration,
        listed_in,
        CURRENT_TIMESTAMP as silver_at
    FROM {{ ref('bronze_amazon_prime') }} 
),

silver_disney_plus_clean_cte as (
    SELECT 
        'disney_plus' as ott_source,
        CONCAT('dsnypls_', show_id) as ott_show_id,
        show_id,
        show_type,
        title,
        director,
        country,
        date_added,
        to_date(date_added, 'Month DD, YYYY') as date_added_dt,
        release_year,
        rating,
        duration,
        listed_in,
        CURRENT_TIMESTAMP as silver_at
    FROM {{ ref('bronze_disney_plus') }}
),

silver_hulu_titles_clean_cte as (
    SELECT 
        'hulu_titles' as ott_source,
        CONCAT('hlttls_', show_id) as ott_show_id,
        show_id,
        show_type,
        title,
        director,
        country,
        date_added,
        to_date(date_added, 'Month DD, YYYY') as date_added_dt,
        release_year,
        rating,
        duration,
        listed_in,
        CURRENT_TIMESTAMP as silver_at
    FROM {{ ref('bronze_hulu_titles') }}
),

final as (
    SELECT * FROM silver_amazon_prime_clean_cte
    UNION ALL
    SELECT * FROM silver_disney_plus_clean_cte
    UNION ALL
    SELECT * FROM silver_hulu_titles_clean_cte
)

SELECT * FROM final