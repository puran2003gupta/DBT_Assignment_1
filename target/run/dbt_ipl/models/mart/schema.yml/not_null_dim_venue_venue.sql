
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select venue
from IPL_DB.mart.dim_venue
where venue is null



  
  
      
    ) dbt_internal_test