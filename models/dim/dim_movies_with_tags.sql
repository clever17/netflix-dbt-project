{{config(
    materialized = 'ephemeral'
)}}

with movies as(
    Select * from {{ref(("dim_movies"))}}
),
tag as(
    Select * from {{ref("dim_genome_tags")}}
),
score as(
    Select * from {{ref("fct_genome_scores")}}
)
Select
    m.movie_id,
    m.movie_titel,
    m.genres,
    t.tag_name,
    s.relevance_score
From movies m
left join scores s on m.movie_id = s.movie_id
left join tags t on t.tag_id = s.tag_id