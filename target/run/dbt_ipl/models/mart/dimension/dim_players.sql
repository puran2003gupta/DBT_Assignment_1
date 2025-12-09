
  
    

create or replace transient table IPL_DB.mart.dim_players
    
    
    
    as (

with raw_players as (
    select batter_name as player_name
    from IPL_DB.staging.stg_ipl_balls

    union
    select bowler_name as player_name
    from IPL_DB.staging.stg_ipl_balls

    union
    select non_striker_name as player_name
    from IPL_DB.staging.stg_ipl_balls

    union
    select player_out as player_name
    from IPL_DB.staging.stg_ipl_balls
    where player_out is not null
)

select
    md5(player_name::string) as player_id,
    player_name,
    current_timestamp()      as created_at,
    current_timestamp()      as updated_at
from (
    select distinct player_name
    from raw_players
    where player_name is not null
) p
    )
;


  