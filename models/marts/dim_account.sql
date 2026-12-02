select
    account_id, company_name, industry, region, signup_date,
    user_count, active_subscription_count, active_mrr
from {{ ref('int_account_activity') }}
