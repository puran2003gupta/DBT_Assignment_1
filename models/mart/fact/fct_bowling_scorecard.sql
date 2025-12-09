{{ config(
    materialized='table',
    unique_key=['player_id', 'team_id']
) }}

with bowling_base as (
    select *
    from {{ ref('int_bowling_base') }}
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
    {{ bowling_average('b.total_runs_conceded', 'b.wickets') }} as bowling_average,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from bowling_base b
join {{ ref('dim_players') }} p
  on b.bowler_name = p.player_name
join {{ ref('dim_teams') }} t
  on b.batting_team_name = t.team_name
