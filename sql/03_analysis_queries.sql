-- Active: 1794335224343@@127.0.0.1@3306@01_schema
-- Active: 1794335224343@@127.0.0.1@3306@it_help_desk-- Active: 1794864734286@@127.0.0.1@3306@it_help_desk
USE it_help_desk;


-- Q1: How many technicians, teams, and support categories are there?
SELECT
    (SELECT COUNT(*) FROM technicians) AS technicians,
    (SELECT COUNT(*) FROM teams)       AS teams,
    (SELECT COUNT(*) FROM categories)  AS categories;


-- Q2: For each support team, count how many technicians are available right now.
--     (A technician is available right now if there the only tickets assigned to them are all resolved.)
SELECT tm.name AS team,
       COUNT(te.technician_id) AS available_technicians
FROM teams tm
LEFT JOIN technicians te
       ON te.team_id = tm.team_id
      AND te.is_active = 1
      AND NOT EXISTS (
            SELECT 1
            FROM ticket_assignments ta
            JOIN ticket_status_changes tsc ON tsc.ticket_id = ta.ticket_id
            JOIN statuses s                ON s.status_id = tsc.status_id
            WHERE ta.technician_id = te.technician_id
              -- latest assignment of the ticket
              AND ta.ticket_assignment_id = (
                    SELECT MAX(ta2.ticket_assignment_id)
                    FROM ticket_assignments ta2
                    WHERE ta2.ticket_id = ta.ticket_id)
              -- latest status of the ticket
              AND tsc.ticket_status_change_id = (
                    SELECT MAX(tsc2.ticket_status_change_id)
                    FROM ticket_status_changes tsc2
                    WHERE tsc2.ticket_id = ta.ticket_id)
              -- ticket is still open
              AND s.name NOT IN ('resolved', 'closed')
      )
GROUP BY tm.team_id, tm.name;


-- Q3: From the Finance department, how many tickets are currently in the <waiting on user> status?
SELECT COUNT(*) AS finance_tickets_waiting_on_user
FROM tickets t
JOIN users u                   ON u.user_id = t.user_id
JOIN departments d             ON d.department_id = u.department_id
JOIN ticket_status_changes tsc ON tsc.ticket_id = t.ticket_id
JOIN statuses s                ON s.status_id = tsc.status_id
WHERE d.name = 'Finance'
  AND s.name = 'waiting on user'
  AND tsc.ticket_status_change_id = (
        SELECT MAX(tsc2.ticket_status_change_id)
        FROM ticket_status_changes tsc2
        WHERE tsc2.ticket_id = t.ticket_id);


-- Q4: How many tickets have changed support category at least once?
SELECT COUNT(DISTINCT ticket_id) AS tickets_that_changed_category
FROM ticket_category_changes;


-- Q5: Which ticket has been reassigned to a new technician the most times?
SELECT ticket_id,
       COUNT(*) - 1 AS times_reassigned
FROM ticket_assignments
GROUP BY ticket_id
HAVING COUNT(*) = (
    SELECT MAX(counts.n)
    FROM (SELECT COUNT(*) AS n
          FROM ticket_assignments
          GROUP BY ticket_id) AS counts
);


-- Q6: Count how many tickets from the 'Printer' category had a resolution time 
--     longer than target resolution time for that category.
SELECT COUNT(*) AS printer_tickets_over_target
FROM tickets t
JOIN categories c            ON c.category_id = t.category_id
JOIN service_expectations se ON se.category_id = t.category_id
                            AND t.created_at >= se.effective_from
                            AND (se.effective_to IS NULL OR t.created_at < se.effective_to)
WHERE c.name = 'Printer'
  AND t.resolved_at IS NOT NULL
  AND TIMESTAMPDIFF(MINUTE, t.created_at, t.resolved_at) > se.target_resolution_minutes;


-- Q7: For the support team 'Alpha', what percentage of tickets from their support 
--     categories met the target response time?
SELECT tm.name AS team,
       COUNT(*) AS total_tickets,
       SUM(CASE WHEN t.first_response_at IS NOT NULL
                 AND TIMESTAMPDIFF(MINUTE, t.created_at, t.first_response_at) <= se.target_response_minutes
                THEN 1 ELSE 0 END) AS met_target,
       ROUND(100 * SUM(CASE WHEN t.first_response_at IS NOT NULL
                             AND TIMESTAMPDIFF(MINUTE, t.created_at, t.first_response_at) <= se.target_response_minutes
                            THEN 1 ELSE 0 END) / COUNT(*), 1) AS percent_met
FROM teams tm
JOIN team_categories tc      ON tc.team_id = tm.team_id
JOIN tickets t               ON t.category_id = tc.category_id
JOIN service_expectations se ON se.category_id = t.category_id
                            AND t.created_at >= se.effective_from
                            AND (se.effective_to IS NULL OR t.created_at < se.effective_to)
WHERE tm.name = 'Alpha'
GROUP BY tm.team_id, tm.name;


-- Q8: Choose three <inappropriate> words. Identify all users and technicians who have 
--     used any of these words at least once in communications, ticket titles, or ticket descriptions.
SELECT 'user' AS person_type, u.user_id AS person_id, u.name
FROM users u
JOIN tickets t ON t.user_id = u.user_id
WHERE CONCAT(' ', t.title, ' ', t.description) LIKE '% damn%'
   OR CONCAT(' ', t.title, ' ', t.description) LIKE '% crap%'
   OR CONCAT(' ', t.title, ' ', t.description) LIKE '% stupid%'
UNION
SELECT 'user', u.user_id, u.name
FROM users u
JOIN communication_logs cl ON cl.user_id = u.user_id
WHERE CONCAT(' ', cl.body) LIKE '% damn%'
   OR CONCAT(' ', cl.body) LIKE '% crap%'
   OR CONCAT(' ', cl.body) LIKE '% stupid%'
UNION
SELECT 'technician', te.technician_id, te.name
FROM technicians te
JOIN communication_logs cl ON cl.technician_id = te.technician_id
WHERE CONCAT(' ', cl.body) LIKE '% damn%'
   OR CONCAT(' ', cl.body) LIKE '% crap%'
   OR CONCAT(' ', cl.body) LIKE '% stupid%';


-- Q9: Which support category generated the highest number of ticket escalations?
SELECT c.name AS category,
       COUNT(*) AS escalations
FROM ticket_escalations e
JOIN ticket_assignments a ON a.ticket_assignment_id = e.ticket_assignment_id
JOIN tickets t            ON t.ticket_id = a.ticket_id
JOIN categories c         ON c.category_id = t.category_id
GROUP BY c.category_id, c.name
HAVING COUNT(*) >= ALL (
    SELECT COUNT(*)
    FROM ticket_escalations e2
    JOIN ticket_assignments a2 ON a2.ticket_assignment_id = e2.ticket_assignment_id
    JOIN tickets t2            ON t2.ticket_id = a2.ticket_id
    GROUP BY t2.category_id
);


-- Q10: For each support team, calculate the percentage of tickets assigned to 
--    them that were eventually escalated to a different team.
SELECT tm.name AS team,
       COUNT(DISTINCT a.ticket_id) AS tickets_assigned,
       COUNT(DISTINCT CASE WHEN e.team_id <> tm.team_id THEN a.ticket_id END) AS escalated_to_other_team,
       ROUND(100 * COUNT(DISTINCT CASE WHEN e.team_id <> tm.team_id THEN a.ticket_id END)
                 / NULLIF(COUNT(DISTINCT a.ticket_id), 0), 1) AS percent_escalated
FROM teams tm
LEFT JOIN technicians te       ON te.team_id = tm.team_id
LEFT JOIN ticket_assignments a ON a.technician_id = te.technician_id
LEFT JOIN ticket_escalations e ON e.ticket_assignment_id = a.ticket_assignment_id
GROUP BY tm.team_id, tm.name;
