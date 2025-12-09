
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select session_id
from IPL_DB.mart.dim_team_session
where session_id is null



  
  
      
    ) dbt_internal_test