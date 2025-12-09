
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select session
from IPL_DB.mart.dim_sessions
where session is null



  
  
      
    ) dbt_internal_test