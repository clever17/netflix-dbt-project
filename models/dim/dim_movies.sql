with src_movies as(
    Select * from {{ref('src_movies')}}
)
Select movieid,
    initcap(trim(title)) as movie_title,
    split(genres, '|') as genre_array,
    genres
From src_movies