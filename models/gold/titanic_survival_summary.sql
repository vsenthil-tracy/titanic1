{{ config(
    materialized='table',
    schema='demo_db'
) }}

select
    sex,
    avg(survived) as survival_rate,
    avg(age) as avg_age,
    count(*) as passenger_count
from {{ ref('clean_titanic') }}
group by sex