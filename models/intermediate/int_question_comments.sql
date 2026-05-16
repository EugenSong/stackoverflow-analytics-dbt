with questions as (
    select * from {{ ref('stg_questions') }} 
),

comments as (
    select * from {{ ref('stg_comments') }}
),

comment_counts as (
    select
        post_id,
        count(*) as total_comments,
        avg(score) as avg_comment_score
    from comments
    group by post_id
),

joined as (
    select
        q.question_id,
        q.question_title,
        q.user_id,
        q.creation_date,
        coalesce(c.total_comments, 0) as total_comments,
        coalesce(c.avg_comment_score, 0) as avg_comment_score
    from questions q
    left join comment_counts c on q.question_id = c.post_id
)

select * from joined