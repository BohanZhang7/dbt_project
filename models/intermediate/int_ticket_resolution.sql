select
    ticket.ticket_id,
    ticket.account_id,
    ticket.opened_at,
    ticket.closed_at,
    ticket.priority,
    ticket.category,
    ticket.status,
    ticket.source_updated_at,
    case
        when ticket.closed_at is not null
        then extract(epoch from (ticket.closed_at - ticket.opened_at)) / 3600.0
    end as resolution_hours
from {{ ref('stg_tickets') }} as ticket
