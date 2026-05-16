with questions as (
    select * from {{ ref('stg_questions') }}
),

votes as (
    select * from {{ ref('stg_votes') }}
),

vote_counts as (
    select
        post_id,
        count(*) as total_votes,
        count(case when vote_type_id = 2 then 1 end) as upvotes,    -- countif(vote_type_id = 2) as upvotes,
        count(case when vote_type_id = 3 then 1 end) as downvotes   -- countif(voute_type_id = 3) as downvotes,
    from votes
    group by post_id
),

joined as (
    select
        q.question_id,
        q.question_title,
        q.score,
        q.view_count,
        q.answer_count,
        q.user_id,
        q.creation_date,
        q.tags,
        coalesce(v.total_votes, 0) as total_votes,
        coalesce(v.upvotes, 0) as upvotes,
        coalesce(v.downvotes, 0) as downvotes,
    from questions q
    left join vote_counts v 
    on q.question_id = v.post_id
)

select * from joined