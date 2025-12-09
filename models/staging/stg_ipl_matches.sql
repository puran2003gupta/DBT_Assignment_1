{{ config(materialized='view') }}

with raw_ipl_matches as (
    select *
    from {{ source('raw_ipl', 'IPL_MATCHES_2008_2022') }}
)

select
    id as match_id,
    city,
    date as match_date,
    season,
    matchnumber as match_number,
    team1 as team1_name,
    team2 as team2_name,
    venue,
    tosswinner   as  s_winner_name,
    tossdecision as toss_decision,
    superover as is_super_over,
    winningteam as winning_team_name,
    wonby       as win_type,
    margin,
    method as result_method,
    player_of_match,
    team1players,
    team2players,
    umpire1,
    umpire2
from raw_ipl_matches
