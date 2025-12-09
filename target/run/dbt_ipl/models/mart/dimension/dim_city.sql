
  
    

create or replace transient table IPL_DB.mart.dim_city
    
    
    
    as (

with raw_cities as (
    select distinct city
    from IPL_DB.staging.stg_ipl_matches
    where city is not null
)

select
    md5(city::string) as city_id,
    city,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from raw_cities
    )
;


  