select
    p.product_id,
    coalesce(t.product_category_name_english,
             p.product_category_name,
             'unknown')                      as category,
    p.product_weight_g::numeric              as weight_g,
    p.product_length_cm::numeric             as length_cm,
    p.product_height_cm::numeric             as height_cm,
    p.product_width_cm::numeric              as width_cm
from {{ source('raw', 'products') }} p
left join {{ source('raw', 'product_category_name_translation') }} t
    on p.product_category_name = t.product_category_name