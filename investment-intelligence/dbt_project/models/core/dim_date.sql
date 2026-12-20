select strftime(d,'%Y%m%d')::int as date_key, d::date as calendar_date,
    year(d) as calendar_year,month(d) as calendar_month,last_day(d) as month_end
from generate_series(date '1900-01-01', date '2099-12-31',interval 1 day) t(d)
