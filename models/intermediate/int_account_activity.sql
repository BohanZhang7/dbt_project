with users_by_account as (
    select account_id, count(*) as user_count
    from {{ ref('stg_users') }}
    group by account_id
),
subscriptions_by_account as (
    select
        account_id,
        sum(case when status = 'active' then 1 else 0 end) as active_subscription_count,
        sum(case when status = 'active' then monthly_recurring_revenue else 0 end) as active_mrr
    from {{ ref('stg_subscriptions') }}
    group by account_id
)
select
    a.account_id,
    a.company_name,
    a.industry,
    a.region,
    a.signup_date,
    coalesce(u.user_count, 0) as user_count,
    coalesce(s.active_subscription_count, 0) as active_subscription_count,
    coalesce(s.active_mrr, 0) as active_mrr
from {{ ref('stg_accounts') }} as a
left join users_by_account as u on a.account_id = u.account_id
left join subscriptions_by_account as s on a.account_id = s.account_id
