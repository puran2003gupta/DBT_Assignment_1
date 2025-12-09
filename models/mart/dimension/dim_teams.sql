{{ config(materialized='table') }}

with raw_teams as (
    select team1_name as team_name from {{ ref('stg_ipl_matches') }}
    union
    select team2_name as team_name from {{ ref('stg_ipl_matches') }}
    union
    select winning_team_name as team_name from {{ ref('stg_ipl_matches') }}
    union
    select batting_team_name as team_name from {{ ref('stg_ipl_balls') }}
)

select
    md5(team_name::string) as team_id,
    team_name,
    current_timestamp()    as created_at,
    current_timestamp()    as updated_at
from (
    select distinct team_name
    from raw_teams
    where team_name is not null
) t
