
  
    

create or replace transient table IPL_DB.mart.dim_team_session
    
    
    
    as (

with raw_team_season as (
    select distinct
        season,
        team1_name as team_name
    from IPL_DB.staging.stg_ipl_matches

    union

    select distinct
        season,
        team2_name as team_name
    from IPL_DB.staging.stg_ipl_matches
)

select
    md5(t.team_id || '|' || s.session_id) as id,
    t.team_id,
    s.session_id,
    current_timestamp()                   as created_at,
    current_timestamp()                   as updated_at
from raw_team_season r
join IPL_DB.mart.dim_teams t
  on r.team_name = t.team_name
join IPL_DB.mart.dim_sessions s
  on r.season::string = s.session
    )
;


  