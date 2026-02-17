{{ config(materialized='table') }}

select
    order_id,
    customer_id,
    order_date,
    revenue,
    country
from (
    select 1 as order_id, 1001 as customer_id, '2024-01-01'::date as order_date, 120.00 as revenue, 'USA' as country
    union all select 2, 1002, '2024-01-02'::date, 80.00, 'USA'
    union all select 3, 1003, '2024-01-03'::date, 150.00, 'Canada'
    union all select 4, 1004, '2024-01-04'::date, 200.00, 'India'
)
