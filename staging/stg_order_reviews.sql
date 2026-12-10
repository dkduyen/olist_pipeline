with ranked as (
    select
        review_id,
        order_id,
        review_score::int                      as review_score,
        review_comment_title,
        review_comment_message,
        review_creation_date::timestamp        as created_at,
        review_answer_timestamp::timestamp     as answered_at,
        row_number() over (
            partition by review_id
            order by review_answer_timestamp desc
        ) as rn
    from {{ source('raw', 'order_reviews') }}
)
select
    review_id, order_id, review_score,
    review_comment_title, review_comment_message,
    created_at, answered_at
from ranked
where rn = 1