with fct_movie_w_tags as(
    Select * from {{ref('dim_movies_with_tags')}}
)

Select * from fct_movie_w_tags