
/*
    Welcome to your first dbt model!
    Did you know that you can also configure models directly within SQL files?
    This will override configurations stated in dbt_project.yml

    Try changing "table" to "view" below
*/

{{ config(materialized='table') }}

with source_amazon_prime as (

    SELECT 
        show_id,
        "type" as show_type,
        title,
        director,
        "cast" as show_cast,
        country,
        date_added,
        release_year,
        rating,
        duration,
        listed_in,
        description,
        CURRENT_TIMESTAMP as bronze_at
    FROM {{ source('public', 'amazon_prime') }}

)

select *
from source_amazon_prime

