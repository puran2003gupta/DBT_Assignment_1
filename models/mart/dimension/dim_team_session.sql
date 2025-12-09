{{ config(materialized='table') }}

with raw_team_season as (
    select distinct
        season,
        team1_name as team_name
    from {{ ref('stg_ipl_matches') }}

    union

    select distinct
        season,
        team2_name as team_name
    from {{ ref('stg_ipl_matches') }}
)

select
    md5(t.team_id || '|' || s.session_id) as id,
    t.team_id,
    s.session_id,
    current_timestamp()                   as created_at,
    current_timestamp()                   as updated_at
from raw_team_season r
join {{ ref('dim_teams') }} t
  on r.team_name = t.team_name
join {{ ref('dim_sessions') }} s
  on r.season::string = s.session
