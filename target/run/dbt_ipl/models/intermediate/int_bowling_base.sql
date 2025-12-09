
  create or replace   view IPL_DB.intermediate.int_bowling_base
  
  
  
  
  as (
    

with balls_raw as (
    select
        bowler_name,
        batting_team_name,
        total_run,
        batsman_run,
        is_wicket_delivery,
        dismissal_kind
    from IPL_DB.staging.stg_ipl_balls
)

select
    bowler_name,
    batting_team_name,
    total_runs_conceded,
    total_sixes,
    total_fours,
    balls_bowled,
    balls_bowled / 6.0 as total_overs,
    wickets
from (
    select
        bowler_name,
        batting_team_name,
        sum(total_run) as total_runs_conceded,
        sum(case when batsman_run = 6 then 1 else 0 end) as total_sixes,
        sum(case when batsman_run = 4 then 1 else 0 end) as total_fours,
        count(*) as balls_bowled,
        sum(
            case 
                when is_wicket_delivery = 1
                     and dismissal_kind not in ('run out', 'retired hurt')
                then 1 else 0
            end
        ) as wickets
    from balls_raw
    group by bowler_name, batting_team_name
) agg
  );

