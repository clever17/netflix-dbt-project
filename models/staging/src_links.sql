WITH raw_links AS (
  SELECT * FROM MOVIELENS.RAW.RAW_LINKS
)

SELECT
  MOVIEID AS movie_id,
  IMBDID AS imdb_id,
  TMDBID AS tmdb_id
FROM raw_links