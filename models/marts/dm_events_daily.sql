{{ config( 
    materialized='dynamic_table',
    warehouse = '{{ chatgpt.warehouse }}',
    meta = {'target_lag' : '1 minute'}
) }}

with events as (
    select event_day,
    event_type
    from {{ ref('stg_raw_events') }}
)
select event_day,
    event_type,count(*) as daily_cnt
    from events
    where event_day = date('2025-12-09')
    group by 1,2;