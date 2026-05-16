with source as (
    select * from {{ source('stackoverflow', 'comments') }}
),

renamed as (
    select
        id as comment_id,
        post_id,
        user_id,
        score,
        text as comment_text,
        creation_date
    from source
)

select * from renamed