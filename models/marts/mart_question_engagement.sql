with question_votes as (
    select * from {{ ref('int_question_votes') }}
),

question_comments as (
    select * from {{ ref('int_question_comments') }}
),

users as (
    select * from {{ ref('stg_users') }}
),

joined as (
    select
        qv.question_id,
        qv.question_title,
        qv.score,
        qv.view_count,
        qv.answer_count,
        qv.tags,
        qv.creation_date,
        qv.total_votes,
        qv.upvotes,
        qv.downvotes,
        qc.total_comments,
        qc.avg_comment_score,
        u.display_name as author_name,
        u.reputation as author_reputation,
        u.location as author_location
    from question_votes qv
    left join question_comments qc on qv.question_id = qc.question_id
    left join users u on qv.user_id = u.user_id
)

select * from joined