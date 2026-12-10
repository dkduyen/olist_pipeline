select
    zip_code_prefix,
    lat,
    lng,
    state
from {{ ref('stg_geolocation') }}