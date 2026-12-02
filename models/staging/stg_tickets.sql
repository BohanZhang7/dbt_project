select
    cast(nullif(trim(cast(ticket_id as varchar)), '') as bigint) as ticket_id,
    cast(nullif(trim(cast(account_id as varchar)), '') as bigint) as account_id,
    cast(nullif(trim(cast(opened_at as varchar)), '') as timestamp) as opened_at,
    cast(nullif(trim(cast(closed_at as varchar)), '') as timestamp) as closed_at,
    lower(nullif(trim(cast(priority as varchar)), '')) as priority,
    lower(nullif(trim(cast(category as varchar)), '')) as category,
    lower(nullif(trim(cast(status as varchar)), '')) as status,
    cast(nullif(trim(cast(updated_at as varchar)), '') as timestamp) as source_updated_at
from {{ source('clouddesk_raw', 'tickets') }}
