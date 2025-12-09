
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select city_id
from IPL_DB.mart.dim_city
where city_id is null



  
  
      
    ) dbt_internal_test