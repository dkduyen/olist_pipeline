select
    p.order_id || '-' || p.payment_sequential      as payment_key,
    p.order_id,
    o.customer_id,
    o.purchased_at::date                           as purchase_date,
    p.payment_sequential,
    p.payment_type,
    p.payment_installments,
    p.payment_value
from {{ ref('stg_order_payments') }} p
join {{ ref('stg_orders') }} o
    on p.order_id = o.order_id