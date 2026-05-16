with source as (
    select * from {{ source('stackoverflow', 'votes') }}
), 

renamed as (
    select 
        id as vote_id,
        post_id,
        vote_type_id,
        creation_date
    from source
)

select * from renamed