select
    cast(nullif(trim(cast(account_id as varchar)), '') as bigint) as account_id,
    nullif(trim(cast(company_name as varchar)), '') as company_name,
    coalesce(nullif(trim(cast(industry as varchar)), ''), 'Unknown') as industry,
    nullif(trim(cast(region as varchar)), '') as region,
    cast(nullif(trim(cast(signup_date as varchar)), '') as date) as signup_date,
    cast(nullif(trim(cast(updated_at as varchar)), '') as timestamp) as source_updated_at
from {{ source('clouddesk_raw', 'accounts') }}
