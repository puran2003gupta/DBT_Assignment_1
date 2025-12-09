{{ config(materialized='view') }}

with raw_ipl_balls as (
    select *
    from {{ source('raw_ipl', 'IPL_BALL_BY_BALL_2008_2022') }}
)

select
    id as match_id,
    innings as innings,
    overs as over_number,
    ballnumber as ball_number,
    batter as batter_name,
    bowler as bowler_name,
    non_striker as non_striker_name,
    extra_type,
    batsman_run,
    extras_run,
    total_run,
    non_boundary,
    isWicketDelivery as is_wicket_delivery,
    player_out,
    kind as dismissal_kind,
    fielders_involved,
    BattingTeam as batting_team_name
from raw_ipl_balls
