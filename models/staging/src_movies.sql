
with raw_movies as(
    Select * From MOVIELENS.RAW.raw_movies
)
Select movie_Id as movieid,
    title,
    genres
from raw_movies