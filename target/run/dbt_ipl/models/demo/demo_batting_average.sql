
  create or replace   view IPL_DB.demo.demo_batting_average
  
  
  
  
  as (
    

with sample_data as (
    select
        'Virat Kohli' as player_name,
        7263          as total_runs,
        101           as dismissals
    union all
    select
        'MS Dhoni'    as player_name,
        5082          as total_runs,
        75            as dismissals
    union all
    select
        'Hardik Pandya' as player_name,
        2303            as total_runs,
        35              as dismissals
    union all
    select
        'AB de Villiers' as player_name,
        5162             as total_runs,
        75               as dismissals
)

select
    player_name,
    total_runs,
    dismissals,
    
    case 
        when dismissals = 0 then null
        else (total_runs::float / dismissals)
    end
 as batting_avg
from sample_data
  );

