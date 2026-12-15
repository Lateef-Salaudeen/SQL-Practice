-- IT Helpdesk Tickets Database
-- Works in SQLite (DB Browser for SQLite, sqliteonline.com, or the sqlite3 command line).
-- The data is made up for practice.

DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS technicians;

-- ---------- 1. Create the tables ----------

CREATE TABLE technicians (
    technician_id INTEGER PRIMARY KEY,
    name          TEXT NOT NULL,
    team          TEXT NOT NULL
);

CREATE TABLE tickets (
    ticket_id     INTEGER PRIMARY KEY,
    title         TEXT NOT NULL,
    category      TEXT NOT NULL,
    priority      TEXT NOT NULL CHECK (priority IN ('Low', 'Medium', 'High')),
    status        TEXT NOT NULL CHECK (status IN ('Open', 'In Progress', 'Resolved')),
    technician_id INTEGER,
    created_date  TEXT NOT NULL,
    resolved_date TEXT,
    FOREIGN KEY (technician_id) REFERENCES technicians (technician_id)
);

-- ---------- 2. Insert sample data ----------

INSERT INTO technicians (technician_id, name, team) VALUES
    (1, 'Ade',    'Hardware'),
    (2, 'Chioma', 'Network'),
    (3, 'Musa',   'Software'),
    (4, 'Ngozi',  'Security');

INSERT INTO tickets (ticket_id, title, category, priority, status, technician_id, created_date, resolved_date) VALUES
    (1,  'Printer offline in accounts',  'Hardware', 'Medium', 'Resolved',    1,    '2026-12-01', '2026-12-01'),
    (2,  'Blue screen on reception PC',  'Hardware', 'High',   'Resolved',    1,    '2026-12-02', '2026-12-04'),
    (3,  'No internet in meeting room',  'Network',  'High',   'Resolved',    2,    '2026-12-02', '2026-12-02'),
    (4,  'Forgotten password (HR user)', 'Account',  'Low',    'Resolved',    3,    '2026-12-03', '2026-12-03'),
    (5,  'Suspicious email reported',    'Security', 'High',   'In Progress', 4,    '2026-12-08', NULL),
    (6,  'Slow laptop',                  'Hardware', 'Medium', 'Open',        1,    '2026-12-09', NULL),
    (7,  'VPN not connecting',           'Network',  'High',   'In Progress', 2,    '2026-12-10', NULL),
    (8,  'Install accounting software',  'Software', 'Low',    'Resolved',    3,    '2026-12-04', '2026-12-07'),
    (9,  'Wi-Fi drops in warehouse',     'Network',  'Medium', 'Open',        2,    '2026-12-11', NULL),
    (10, 'New staff account setup',      'Account',  'Medium', 'Resolved',    3,    '2026-12-05', '2026-12-06'),
    (11, 'Monitor not displaying',       'Hardware', 'Low',    'Open',        NULL, '2026-12-14', NULL),
    (12, 'Antivirus alert on server',    'Security', 'High',   'Open',        NULL, '2026-12-14', NULL);

-- ---------- 3. Practice queries ----------

-- Q1. Show all tickets that are not resolved, most urgent first.
SELECT ticket_id, title, priority, status
FROM tickets
WHERE status != 'Resolved'
ORDER BY CASE priority WHEN 'High' THEN 1 WHEN 'Medium' THEN 2 ELSE 3 END,
         created_date;

-- Q2. How many tickets are in each category?
SELECT category, COUNT(*) AS total_tickets
FROM tickets
GROUP BY category
ORDER BY total_tickets DESC;

-- Q3. How many tickets are in each status?
SELECT status, COUNT(*) AS total_tickets
FROM tickets
GROUP BY status;

-- Q4. How many tickets does each technician have? (JOIN)
SELECT t.name, t.team, COUNT(k.ticket_id) AS total_tickets
FROM technicians AS t
LEFT JOIN tickets AS k ON k.technician_id = t.technician_id
GROUP BY t.technician_id, t.name, t.team
ORDER BY total_tickets DESC;

-- Q5. Which technicians have more than 2 tickets? (HAVING)
SELECT t.name, COUNT(*) AS total_tickets
FROM technicians AS t
JOIN tickets AS k ON k.technician_id = t.technician_id
GROUP BY t.technician_id, t.name
HAVING COUNT(*) > 2;

-- Q6. Which tickets have no technician assigned?
SELECT ticket_id, title, priority
FROM tickets
WHERE technician_id IS NULL;

-- Q7. Average days to resolve a ticket, by category (resolved tickets only).
SELECT category,
       ROUND(AVG(julianday(resolved_date) - julianday(created_date)), 1) AS avg_days_to_resolve
FROM tickets
WHERE status = 'Resolved'
GROUP BY category
ORDER BY avg_days_to_resolve DESC;

-- Q8. Which unresolved tickets are more than 5 days old? (Reference date: 2026-12-15)
SELECT ticket_id, title,
       CAST(julianday('2026-12-15') - julianday(created_date) AS INTEGER) AS days_open
FROM tickets
WHERE status != 'Resolved'
  AND julianday('2026-12-15') - julianday(created_date) > 5
ORDER BY days_open DESC;

-- Q9. Which category has the most tickets?
SELECT category, COUNT(*) AS total_tickets
FROM tickets
GROUP BY category
ORDER BY total_tickets DESC
LIMIT 1;

-- Q10. List high-priority tickets with the technician's name (or 'Unassigned').
SELECT k.ticket_id, k.title, k.status,
       COALESCE(t.name, 'Unassigned') AS technician
FROM tickets AS k
LEFT JOIN technicians AS t ON t.technician_id = k.technician_id
WHERE k.priority = 'High'
ORDER BY k.created_date;
