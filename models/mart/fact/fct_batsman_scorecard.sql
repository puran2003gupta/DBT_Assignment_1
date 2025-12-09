{{ config(
    materialized='table',
    unique_key=['player_id', 'team_id']
) }}

with batting_base as (
    select *
    from {{ ref('int_batting_base') }}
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
    {{ batting_average('b.total_runs', 'b.dismissals') }} as batting_average,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from batting_base b
join {{ ref('dim_players') }} p
  on b.batter_name = p.player_name
join {{ ref('dim_teams') }} t
  on b.batting_team_name = t.team_name
