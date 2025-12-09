
  
    

create or replace transient table IPL_DB.mart.dim_venue
    
    
    
    as (

with raw_venues as (
    select distinct venue
    from IPL_DB.staging.stg_ipl_matches
    where venue is not null
)

select
    md5(venue::string) as venue_id,
    venue,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from raw_venues
    )
;


  