with source as (
    select * from {{ source('stackoverflow', 'posts_questions') }}
),

renamed as (
    select 
        id as question_id,
        title as question_title,
        body as question_body,
        accepted_answer_id,
        answer_count,
        comment_count,
        view_count,
        score,
        tags,
        owner_user_id as user_id,
        creation_date,
        last_edit_date,
        last_activity_date
    from source 
)

select * from renamed


/*
What's happening here
================================================================================================
source CTE — pulls raw data from the Stack Overflow public dataset
renamed CTE — selects only the columns we need and renames them to be clean and consistent
No business logic, no joins, no aggregations — staging is cleaning only

This is intentionally minimal. The only job of a staging model is to give you a clean, consistently named foundation to build on. 
All the interesting work happens in intermediate.
*/