select
    gs.d::date                                   as date_key,
    extract(year from gs.d)::int                 as year,
    extract(quarter from gs.d)::int              as quarter,
    extract(month from gs.d)::int                as month,
    trim(to_char(gs.d, 'Month'))                 as month_name,
    date_trunc('month', gs.d)::date              as month_start,
    extract(isodow from gs.d)::int               as day_of_week,
    trim(to_char(gs.d, 'Day'))                   as day_name,
    extract(isodow from gs.d) in (6, 7)          as is_weekend
from generate_series(
    '2016-01-01'::date, '2018-12-31'::date, interval '1 day'
) as gs(d)