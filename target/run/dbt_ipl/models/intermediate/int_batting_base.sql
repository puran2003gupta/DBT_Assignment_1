
  create or replace   view IPL_DB.intermediate.int_batting_base
  
  
  
  
  as (
    

with balls_raw as (
    select
        match_id,
        batting_team_name,
        batter_name,
        batsman_run,
        total_run,
        is_wicket_delivery,
        player_out
    from IPL_DB.staging.stg_ipl_balls
)

select
    batter_name,
    batting_team_name,
    total_balls_faced,
    total_runs,
    total_sixes,
    total_fours,
    case 
        when total_runs >= 50 and total_runs < 100 then 1 
        else 0 
    end as fifties,
    case 
        when total_runs >= 100 then 1 
        else 0 
    end as hundreds,
    dismissals
from (
    select
        batter_name,
        batting_team_name,
        count(*) as total_balls_faced,
        sum(batsman_run) as total_runs,
        sum(case when batsman_run = 6 then 1 else 0 end) as total_sixes,
        sum(case when batsman_run = 4 then 1 else 0 end) as total_fours,
        sum(
            case 
                when is_wicket_delivery = 1
                     and player_out = batter_name
                then 1 else 0 
            end
        ) as dismissals
    from balls_raw
    group by batter_name, batting_team_name
) agg
  );

