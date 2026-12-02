select
    cast(nullif(trim(cast(subscription_id as varchar)), '') as bigint) as subscription_id,
    cast(nullif(trim(cast(account_id as varchar)), '') as bigint) as account_id,
    lower(nullif(trim(cast(plan as varchar)), '')) as plan,
    cast(nullif(trim(cast(seats as varchar)), '') as integer) as seats,
    cast(nullif(trim(cast(mrr as varchar)), '') as decimal(18,2)) as monthly_recurring_revenue,
    lower(nullif(trim(cast(status as varchar)), '')) as status,
    cast(nullif(trim(cast(started_at as varchar)), '') as date) as started_at,
    cast(nullif(trim(cast(updated_at as varchar)), '') as timestamp) as source_updated_at
from {{ source('clouddesk_raw', 'subscriptions') }}
