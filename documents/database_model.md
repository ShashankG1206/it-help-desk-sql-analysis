# Database model

| Table | Purpose |
|---|---|
| departments | Employee organizational units |
| users | Ticket requesters linked to departments |
| categories | Support issue categories |
| service_expectations | Effective-dated response and resolution targets |
| teams | Support teams |
| team_categories | Many-to-many bridge between teams and categories |
| technicians | Technicians assigned to teams, with an active flag |
| statuses | Ticket status lookup |
| tickets | Issue details, current stored category and lifecycle timestamps |
| ticket_status_changes | Status transition history |
| ticket_assignments | Technician assignment history |
| ticket_escalations | Assignment-linked escalation destination and timestamp |
| communication_logs | User or technician messages |
| ticket_category_changes | Old and new category for each category change |

A department has many users; a user can submit multiple tickets. Each ticket references one stored category and can have many status, assignment, communication and category-change events. A team has many technicians; teams can cover multiple categories and vice versa. An escalation references a specific assignment and destination team. Service targets are linked to categories with validity periods.

During the development of our database, we realized that the original ERD did not provide a way to track changes in ticket categories. Although the tickets table stored the current category, updating it would overwrite the previous category information.

To address this limitation, we introduced a new table called ticket_category_changes. This table records the ticket ID, previous category, new category and the timestamp of each change.

Adding this table allowed us to preserve historical records, track ticket reclassification and analyze changes in support categories without losing existing information.
As a result, our database evolved from 13 tables in the third-draft ERD to 14 tables in the final implementation.