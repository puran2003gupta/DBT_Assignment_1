
  
    

create or replace transient table IPL_DB.mart.fct_batsman_scorecard
    
    
    
    as (

with batting_base as (
    select *
    from IPL_DB.intermediate.int_batting_base
)

select
    md5(p.player_id || '|' || t.team_id) as id,
    p.player_id,
    t.team_id,
    b.total_runs,
    b.total_balls_faced,
    b.total_sixes,
    b.total_fours,
    b.fifties,
    b.hundreds,
    
    case 
        when b.dismissals = 0 then null
        else (b.total_runs::float / b.dismissals)
    end
 as batting_average,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from batting_base b
join IPL_DB.mart.dim_players p
  on b.batter_name = p.player_name
join IPL_DB.mart.dim_teams t
  on b.batting_team_name = t.team_name
    )
;


  