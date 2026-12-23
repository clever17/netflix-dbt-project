{{config(materialized='table')}}

with fct_ratings as(
    Select * from {{ref('fct_ratings')}}
),
seed_dates as(
    Select * from {{ref('seeds_movie_release_dates')}}
)

SELECT 
    f.*,
    CASE
        WHEN d.release_date IS NULL THEN 'unknown'
        ELSE 'known'
    END AS release_info_available
FROM fct_ratings f
LEFT JOIN seed_dates d
ON f.movie_id = d.movie_id