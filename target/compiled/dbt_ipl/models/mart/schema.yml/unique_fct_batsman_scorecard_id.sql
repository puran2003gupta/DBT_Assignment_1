
    
    

select
    id as unique_field,
    count(*) as n_records

from IPL_DB.mart.fct_batsman_scorecard
where id is not null
group by id
having count(*) > 1


