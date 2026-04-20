{{ config(materialized='view') }}

with source as (
    select * from {{ source('raw', 'customers') }}
),

renamed as (
    select
      customer_id,
        customer_name,
        city, 
        signup_date as customer_since
	from source

  )

select * from renamed
