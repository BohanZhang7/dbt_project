select
    cast(nullif(trim(cast(user_id as varchar)), '') as bigint) as user_id,
    cast(nullif(trim(cast(account_id as varchar)), '') as bigint) as account_id,
    lower(nullif(trim(cast(email as varchar)), '')) as email,
    lower(nullif(trim(cast(role as varchar)), '')) as role,
    cast(nullif(trim(cast(created_at as varchar)), '') as date) as created_at,
    cast(nullif(trim(cast(last_login as varchar)), '') as date) as last_login,
    cast(nullif(trim(cast(updated_at as varchar)), '') as timestamp) as source_updated_at
from {{ source('clouddesk_raw', 'users') }}
