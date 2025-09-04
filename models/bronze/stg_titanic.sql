{{ config(
    materialized='table',
    schema='demo_db'
) }}

SELECT *
FROM {{ source('demo_source', 'titanic') }}