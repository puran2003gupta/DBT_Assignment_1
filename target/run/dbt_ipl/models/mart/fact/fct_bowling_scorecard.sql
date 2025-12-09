
  
    

create or replace transient table IPL_DB.mart.fct_bowling_scorecard
    
    
    
    as (

with bowling_base as (
    select *
    from IPL_DB.intermediate.int_bowling_base
)

select
    md5(p.player_id || '|' || t.team_id) as id,
    p.player_id,
    t.team_id,
    b.total_runs_conceded as total_runs,
    b.total_overs,
    b.total_sixes,
    b.total_fours,
    b.wickets        as total_wickets,
    
    case 
        when b.wickets = 0 then null
        else (b.total_runs_conceded::float / b.wickets)
    end
 as bowling_average,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from bowling_base b
join IPL_DB.mart.dim_players p
  on b.bowler_name = p.player_name
join IPL_DB.mart.dim_teams t
  on b.batting_team_name = t.team_name
    )
;


  