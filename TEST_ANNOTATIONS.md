# CloudDesk test annotations

## stg_accounts
- `account_id` / `unique`. Duplicate accounts would multiply account metrics and ticket joins.
- `account_id` / `not_null`. Missing account IDs cannot identify customers in sales or support reports.

## stg_users
- `user_id` / `unique`. A repeated user would inflate the account user count.
- `account_id` / `not_null`. Users without an account would disappear from account counts.
- `account_id` / `relationships`. Orphan users would disappear when counts join to accounts.

## stg_subscriptions
- `subscription_id` / `unique`. A duplicate subscription could inflate MRR and make the snapshot key ambiguous.
- `subscription_id` / `not_null`. Missing IDs prevent dbt from linking snapshot versions to a subscription.
- `account_id` / `not_null`. Subscriptions without an account cannot contribute to account revenue.
- `account_id` / `relationships`. An orphan subscription would drop out of account revenue reporting.
- `status` / `not_null`. Missing status makes active revenue unknown and would be counted as zero.
- `status` / `accepted_values`. Unexpected status would silently drop subscription revenue from active MRR.

## stg_tickets
- `ticket_id` / `unique`. Duplicate tickets would inflate volume and bias average resolution time.
- `priority` / `accepted_values`. Unrecognized priorities would split support workload groups.

## dim_account
- `account_id` / `unique`. Duplicate mart account keys would multiply support tickets in BI joins.
- `account_id` / `not_null`. Every mart account must have a joinable ID.

## fct_tickets
- `ticket_id` / `unique`. Two fact rows for one ticket inflate volume.
- `ticket_id` / `not_null`. A missing ticket ID prevents tracing a fact back to support.
- `account_id` / `not_null`. A ticket without an account cannot be assigned to a customer.
- `account_id` / `relationships`. Orphan tickets would be excluded from account-level reporting.
- `status` / `not_null`. Missing status hides tickets from backlog and closure metrics.
- `status` / `accepted_values`. Unexpected statuses fall outside defined backlog and closure metrics.
- `opened_at` / `not_null`. Missing opening time prevents ticket trend and elapsed-time reporting.

## Custom SQL test
- `ticket_resolution_matches_status` returns tickets where a closed or resolved ticket lacks a closure time, an open ticket has one, or a ticket closes before it opens. The first issue hides tickets from resolution reporting, the second mixes backlog and resolved work, and the third biases elapsed hours downward.
