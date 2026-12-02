select
    ticket_id, account_id, opened_at, closed_at, priority, category, status,
    resolution_hours, 1 as ticket_count, source_updated_at
from {{ ref('int_ticket_resolution') }}
