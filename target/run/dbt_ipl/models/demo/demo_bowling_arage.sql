
  create or replace   view IPL_DB.demo.demo_bowling_arage
  
  
  
  
  as (
    

with sample_data as (
    select
        'Jasprit Bumrah' as player_name,
        3250             as runs_conceded,
        145              as wickets
    union all
    select
        'Yuzvendra Chahal' as player_name,
        4200               as runs_conceded,
        187                as wickets
    union all
    select
        'Rashid Khan' as player_name,
        2800          as runs_conceded,
        150           as wickets
    union all
    select
        'Bhuvneshwar Kumar' as player_name,
        3900                 as runs_conceded,
        154                  as wickets
)

select
    player_name,
    runs_conceded,
    wickets,
    
    case 
        when wickets = 0 then null
        else (runs_conceded::float / wickets)
    end
 as bowling_avg
from sample_data
  );

