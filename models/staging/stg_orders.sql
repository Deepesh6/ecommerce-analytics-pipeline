{{ config(materialized='incremental', unique_key='order_id') }}

with source as (
    select * from {{ source('raw', 'orders') }}
),

renamed as (
    select
        order_id,
        customer_id,
        amount      as revenue,
        status,
        created_at  as order_date
    from source
    where status = 'complete'

    {% if is_incremental() %}
        and created_at > (select max(order_date) from {{ this }})
    {% endif %}
)

select * from renamed
