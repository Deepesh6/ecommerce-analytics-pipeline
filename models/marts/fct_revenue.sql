{{ config(materialized='table') }}

with cte1 as (
    Select * from {{ref('stg_customers')}}
), 
cte2 as (
        Select * from {{ref('stg_orders')}}
),
cte3 as (Select c1.customer_id, customer_name, city, coalesce(sum(revenue), 0) as total_revenue, count(order_id) as order_count
from cte1 c1
left join cte2 c2
on c1.customer_id = c2.customer_id
group by c1.customer_id, c1.customer_name, c1.city
)

Select * from cte3
