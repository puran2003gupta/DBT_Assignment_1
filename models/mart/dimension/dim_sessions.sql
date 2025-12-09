{{ config(materialized='table') }}

with raw_sessions as (
    select distinct season
    from {{ ref('stg_ipl_matches') }}
    where season is not null
)

select
    md5(season::string) as session_id,
    season::string      as session,
    current_timestamp() as created_at,
    current_timestamp() as updated_at
from raw_sessions
