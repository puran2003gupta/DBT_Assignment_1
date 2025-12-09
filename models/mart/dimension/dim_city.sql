{{ config(materialized='table') }}

with raw_cities as (
    select distinct city
    from {{ ref('stg_ipl_matches') }}
    where city is not null
)

select
    md5(city::string) as city_id,
    city,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from raw_cities
