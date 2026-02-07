{{ config ( materialized = 'table') }}

with raw as (
    select 
    event_id,
    user_id,
    event_type,
    CAST(event_ts AS TIMESTAMP) AS event_ts
    from {{ ref('raw_events') }}
)
select * from raw