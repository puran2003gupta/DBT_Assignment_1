
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select team_id
from IPL_DB.mart.fct_batsman_scorecard
where team_id is null



  
  
      
    ) dbt_internal_test