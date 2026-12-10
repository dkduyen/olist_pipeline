select
    geolocation_zip_code_prefix          as zip_code_prefix,
    avg(geolocation_lat::numeric)        as lat,
    avg(geolocation_lng::numeric)        as lng,
    min(geolocation_state)               as state
from {{ source('raw', 'geolocation') }}
group by 1