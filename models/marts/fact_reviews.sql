select
    r.review_id,
    r.order_id,
    o.customer_id,
    o.purchased_at::date                           as purchase_date,
    r.review_score,
    r.created_at,
    r.answered_at,
    coalesce(length(trim(r.review_comment_message)), 0) > 0
                                                   as has_comment
from {{ ref('stg_order_reviews') }} r
join {{ ref('stg_orders') }} o
    on r.order_id = o.order_id
    