
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select city
from IPL_DB.mart.dim_city
where city is null



  
  
      
    ) dbt_internal_test