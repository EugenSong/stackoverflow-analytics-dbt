with source as (
    select * from {{ source('stackoverflow', 'users') }}
),

renamed as (
    select 
        id as user_id,
        display_name,
        reputation,
        views as profile_views,
        up_votes,
        down_votes,
        location,
        creation_date,
        last_access_date
    from source
)

select * from renamed