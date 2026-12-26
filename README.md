# it-help-desk-sql-analysis
MySQL-based IT help desk database and operational analytics project focused on ticket management, SLA performance, technician workload and cross-team escalations.


# IT Help Desk SQL Analysis

A collaborative academic database project from the Data Science and Machine Learning program at RRC Polytech. The project models an organization's IT support workflow and uses SQL to answer operational questions about ticket routing, team workload, service targets and escalation.

## Business problem

A help desk needs to retain ticket history rather than overwrite it every time an issue changes status, technician or support category. Managers need to understand which queues are overloaded, where service targets are missed and how often tickets are transferred between teams.

## Project scope

| Sample dataset | Count |
|---|---:|
| Relational tables | 14 |
| Tickets | 29 |
| Departments | 10 |
| Support categories | 10 |
| Support teams | 9 |
| Technicians | 17 |
| Ticket assignment events | 38 |
| Escalation events | 12 |

The provided academic sample covers Names, email addresses and phone numbers in the person tables were replaced for this portfolio version. This is a small demonstration dataset, not evidence of actual company performance.

## Tools and approach

- MySQL relational database, primary and foreign keys, junction tables.
- SQL joins, correlated subqueries, aggregation, CASE, UNION and NULLIF.
- Effective-dated service targets and event histories for statuses, assignments, escalations and category changes.
- Ten analytical queries addressing business questions.


## Sample findings

| Finding | Interpretation |
|---|---|
| Network: 5 of 12 escalation events | Review common network incidents and first-line resolution procedures. |
| Delta: 0 available technicians; 7 incoming escalation events | Investigate workload and routing capacity. Availability is defined by query 2, not a live staffing schedule. |
| Printer: 3 of 6 resolved tickets missed the resolution target | Investigate recurring printer issues and repair bottlenecks. |
| Alpha: 7 of 11 tickets met the response target (63.6%) | Review first-response coverage, including unanswered tickets. |
| 11 of 29 tickets changed category at least once | Improve initial ticket classification and routing. |
| Bravo: 7 of 12 assigned tickets had a cross-team escalation (58.3%) | Review triage and team responsibilities. |


## Repository contents
- Three sql files: schema, sample inserts, ten business queries
- diagrams: relationship diagram
- documents: database model
## Collaboration and individual contribution

This was a group academic project. I, Shashank Gautam is preparing this portfolio copy of the group work.

## My contribution
- Collaborated in a three-member team to develop a 14-table relational database for IT help desk operations.

- Designed five database tables supporting ticket management, historical tracking and SLA monitoring, and established entity relationships.

- Developed SQL queries using joins, correlated subqueries, conditional aggregation and date-time calculations to analyze ticket statuses, SLA compliance and escalations.

- Contributed to sample data generation and identified operational insights, including a 63.6%        response SLA compliance rate for Alpha-supported categories.

## Limitations

The sample is small; historical status and assignment queries assume increasing IDs reflect event order. Some metrics use the current stored category rather than the category at the event time. 
