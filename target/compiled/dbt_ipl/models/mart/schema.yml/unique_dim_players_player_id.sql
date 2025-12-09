
    
    

select
    player_id as unique_field,
    count(*) as n_records

from IPL_DB.mart.dim_players
where player_id is not null
group by player_id
having count(*) > 1


