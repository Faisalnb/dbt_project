select 
event_id,user_id,event_type,event_ts
from {{ ref('raw_events') }}
where event_type in ('login','logout','click','purchase')