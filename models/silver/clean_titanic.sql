{{ config(
    materialized='table',
    schema='demo_db'
) }}

select
    passengerid,
    name,
    sex,
    case 
        when age is null then 0
        else age
    end as age,
    embarked,
    fare,
    survived
from {{ ref('stg_titanic') }}
where passengerid is not null