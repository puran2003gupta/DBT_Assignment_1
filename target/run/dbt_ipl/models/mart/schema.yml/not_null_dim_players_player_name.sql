
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select player_name
from IPL_DB.mart.dim_players
where player_name is null



  
  
      
    ) dbt_internal_test