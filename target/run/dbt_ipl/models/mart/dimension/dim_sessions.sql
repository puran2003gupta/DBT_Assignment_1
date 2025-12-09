
  
    

create or replace transient table IPL_DB.mart.dim_sessions
    
    
    
    as (

with raw_sessions as (
    select distinct season
    from IPL_DB.staging.stg_ipl_matches
    where season is not null
)

select
    md5(season::string) as session_id,
    season::string      as session,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from raw_sessions
    )
;


  