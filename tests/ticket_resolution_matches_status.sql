-- Failing rows would distort time-to-close reports or the open-ticket backlog.
select ticket_id, status, opened_at, closed_at, resolution_hours
from {{ ref('fct_tickets') }}
where
    (status in ('resolved', 'closed') and closed_at is null)
    or (status = 'open' and closed_at is not null)
    or closed_at < opened_at
