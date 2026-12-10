select
    i.order_id || '-' || i.order_item_id           as order_item_key,
    i.order_id,
    i.order_item_id,
    o.customer_id,
    i.product_id,
    i.seller_id,
    o.purchased_at::date                           as purchase_date,
    o.order_status,
    i.price,
    i.freight_value,
    i.price + i.freight_value                      as total_item_value,
    o.purchased_at,
    o.delivered_at,
    o.estimated_delivery_at,
    case when o.delivered_at is not null then
        round((extract(epoch from (o.delivered_at - o.purchased_at)) / 86400)::numeric, 2)
    end                                            as delivery_days,
    round((extract(epoch from (o.estimated_delivery_at - o.purchased_at)) / 86400)::numeric, 2)
                                                   as estimated_delivery_days,
    case when o.delivered_at is not null then
        round((extract(epoch from (o.delivered_at - o.estimated_delivery_at)) / 86400)::numeric, 2)
    end                                            as delivery_delay_days,
    case when o.delivered_at is not null then
        o.delivered_at <= o.estimated_delivery_at
    end                                            as is_on_time
from {{ ref('stg_order_items') }} i
join {{ ref('stg_orders') }} o
    on i.order_id = o.order_id