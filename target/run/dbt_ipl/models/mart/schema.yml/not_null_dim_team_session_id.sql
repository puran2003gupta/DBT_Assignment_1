
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select id
from IPL_DB.mart.dim_team_session
where id is null



  
  
      
    ) dbt_internal_test