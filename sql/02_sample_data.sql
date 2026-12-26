-- Active: 1794335224343@@127.0.0.1@3306@it_help_desk
-- Active: 1794335224343@@127.0.0.1@3306@it_help_desk-- Active: 1794335224343@@127.0.0.1@3306@it_help_desk-- Active: 1794335224343@@127.0.0.1@3306@it_help_desk-- Active: 1794335224343@@127.0.0.1@3306@mysql-- Active: 1794335224343@@127.0.0.1@3306@it_help_desk
USE it_help_desk;

INSERT INTO departments (name) VALUES
    ('Finance'),            -- 1
    ('HR'),                 -- 2
    ('Sales'),              -- 3
    ('Operations'),         -- 4
    ('Legal'),              -- 5
    ('Marketing'),          -- 6
    ('Procurement'),        -- 7
    ('Customer Service'),   -- 8
    ('Engineering'),        -- 9
    ('Facilities');         -- 10


INSERT INTO users (department_id, name, email, phone) VALUES
    (1,  'Ava Chen',       'ava@corp.com',    '204-555-0101'),   -- 1
    (1,  'Ben Okafor',     'ben@corp.com',    '204-555-0102'),   -- 2
    (3,  'Cara Singh',     'cara@corp.com',   NULL),             -- 3
    (2,  'Dan Moreau',     'dan@corp.com',    '204-555-0104'),   -- 4
    (4,  'Eli Park',       'eli@corp.com',    NULL),             -- 5
    (1,  'Fay Larsen',     'fay@corp.com',    '204-555-0106'),   -- 6
    (5,  'Gus Alvarez',    'gus@corp.com',    '204-555-0107'),   -- 7
    (6,  'Hana Kim',       'hana@corp.com',   NULL),             -- 8
    (1,  'Ian Walsh',      'ian@corp.com',    '204-555-0109'),   -- 9
    (2,  'Jade Tremblay',  'jade@corp.com',   '204-555-0110'),   -- 10
    (3,  'Kyle Dubois',    'kyle@corp.com',   NULL),             -- 11
    (4,  'Lena Fischer',   'lena@corp.com',   '204-555-0112'),   -- 12
    (1,  'Mo Hassan',      'mo@corp.com',     '204-555-0113'),   -- 13
    (6,  'Nina Rossi',     'nina@corp.com',   NULL),             -- 14
    (7,  'Omar Haddad',    'omar@corp.com',   '204-555-0114'),   -- 15
    (8,  'Priya Menon',    'priya@corp.com',  NULL),             -- 16
    (9,  'Quinn Barrett',  'quinn@corp.com',  '204-555-0116'),   -- 17
    (10, 'Rosa Delgado',   'rosa@corp.com',   '204-555-0117');   -- 18


INSERT INTO categories (name, description) VALUES
    ('Printer',            'Printers and scanners'),                -- 1
    ('Network',            'Wifi, VPN, internet'),                  -- 2
    ('Email',              'Mailbox and calendar'),                 -- 3
    ('Software',           'Apps and installs'),                    -- 4
    ('Hardware',           'Laptops, monitors, devices'),           -- 5
    ('Security',           'Accounts, passwords, access'),          -- 6
    ('Phone',              'Desk phones and voicemail'),            -- 7
    ('Database',           'Database access and reports'),          -- 8
    ('Video Conferencing', 'Meeting rooms, cameras, headsets'),     -- 9
    ('Mobile Devices',     'Company phones and tablets');           -- 10


INSERT INTO service_expectations
    (category_id, target_response_minutes, target_resolution_minutes, effective_from, effective_to) VALUES
    (1,  60,  240,  '2026-01-01', NULL),           -- 1  Printer
    (2,  30,  480,  '2026-01-01', '2026-09-01'),   -- 2  Network (old target)
    (3,  30,  240,  '2026-01-01', NULL),           -- 3  Email
    (4,  60,  720,  '2026-01-01', NULL),           -- 4  Software
    (5,  120, 1440, '2026-01-01', NULL),           -- 5  Hardware
    (2,  20,  360,  '2026-09-01', NULL),           -- 6  Network (new target)
    (6,  15,  120,  '2026-01-01', NULL),           -- 7  Security
    (7,  60,  480,  '2026-01-01', NULL),           -- 8  Phone
    (8,  45,  600,  '2026-01-01', NULL),           -- 9  Database
    (9,  30,  240,  '2026-01-01', NULL),           -- 10 Video Conferencing
    (10, 90,  960,  '2026-01-01', NULL),           -- 11 Mobile Devices
    (4,  90,  960,  '2025-01-01', '2026-01-01');   -- 12 Software (older target)


INSERT INTO teams (name) VALUES
    ('Alpha'),     -- 1
    ('Bravo'),     -- 2
    ('Charlie'),   -- 3
    ('Delta'),     -- 4
    ('Echo'),      -- 5
    ('Foxtrot'),   -- 6
    ('Golf'),      -- 7
    ('Hotel'),     -- 8
    ('India');     -- 9


INSERT INTO team_categories (team_id, category_id) VALUES
    (1, 1), (1, 5),   -- Alpha: Printer, Hardware
    (2, 2), (2, 3),   -- Bravo: Network, Email
    (3, 4),           -- Charlie: Software
    (4, 6), (4, 5),   -- Delta: Security, Hardware (shared with Alpha)
    (2, 7),           -- Bravo: Phone
    (5, 8), (5, 4),   -- Echo: Database, Software (shared with Charlie)
    (6, 9),           -- Foxtrot: Video Conferencing
    (7, 10),          -- Golf: Mobile Devices
    (9, 9);           -- India: Video Conferencing (shared with Foxtrot)


INSERT INTO technicians (team_id, name, email, phone, is_active) VALUES
    (1, 'Tom Reyes',    'tom@corp.com',   '204-555-0201', 1),   -- 1
    (1, 'Uma Patel',    'uma@corp.com',   NULL,           1),   -- 2
    (2, 'Vik Nair',     'vik@corp.com',   '204-555-0203', 1),   -- 3
    (2, 'Wes Brown',    'wes@corp.com',   NULL,           1),   -- 4
    (3, 'Xia Lin',      'xia@corp.com',   '204-555-0205', 1),   -- 5
    (3, 'Yan Costa',    'yan@corp.com',   NULL,           1),   -- 6
    (4, 'Zoe Martin',   'zoe@corp.com',   '204-555-0207', 1),   -- 7
    (4, 'Abel Tesfaye', 'abel@corp.com',  NULL,           1),   -- 8
    (1, 'Bea Novak',    'bea@corp.com',   '204-555-0209', 1),   -- 9
    (2, 'Cy Lund',      'cy@corp.com',    NULL,           1),   -- 10
    (3, 'Dev Gupta',    'dev@corp.com',   '204-555-0211', 1),   -- 11
    (4, 'Eve Sato',     'eve@corp.com',   NULL,           0),   -- 12 (inactive)
    (5, 'Faye Ortiz',   'faye@corp.com',  '204-555-0213', 1),   -- 13
    (6, 'Gil Bianchi',  'gil@corp.com',   NULL,           1),   -- 14
    (7, 'Hugo Lam',     'hugo@corp.com',  '204-555-0215', 1),   -- 15
    (8, 'Ivy Okoro',    'ivy@corp.com',   '204-555-0216', 1),   -- 16
    (9, 'Jax Moreau',   'jax@corp.com',   NULL,           1);   -- 17


INSERT INTO statuses (name, sort_order) VALUES
    ('new', 1), ('in progress', 2), ('waiting on user', 3), ('resolved', 4), ('closed', 5),
    ('on hold', 6), ('escalated', 7), ('reopened', 8), ('cancelled', 9);


INSERT INTO tickets
    (user_id, category_id, title, description, created_at, first_response_at, resolved_at, closed_at) VALUES
    -- 1
    (1,  1, 'Printer jams',                    'Paper keeps jamming on floor 2.',        '2026-10-01 09:00', '2026-10-01 09:30', '2026-10-01 12:00', NULL),
    -- 2
    (2,  1, 'Printer offline, damn',           'Printer shows offline every morning.',   '2026-10-02 09:00', '2026-10-02 11:00', '2026-10-03 09:00', NULL),
    -- 3
    (1,  2, 'Wifi down',                       'No wifi in the Finance wing.',           '2026-10-03 10:00', '2026-10-03 10:10', NULL,               NULL),
    -- 4
    (3,  3, 'Cannot send email',               'Outlook says message not sent.',         '2026-10-04 08:00', '2026-10-04 08:20', '2026-10-04 10:00', '2026-10-05 09:00'),
    -- 5
    (4,  4, 'Excel crashes, crap',             'Excel closes when opening big files.',   '2026-10-05 08:30', '2026-10-05 08:50', NULL,               NULL),
    -- 6
    (5,  5, 'Laptop screen broken',            'Screen cracked after a drop.',           '2026-10-06 09:00', '2026-10-06 09:20', NULL,               NULL),
    -- 7
    (6,  1, 'Printer toner empty',             'Need new toner for the Finance printer.','2026-10-07 14:00', NULL,               NULL,               NULL),
    -- 8
    (3,  2, 'VPN is slow',                     'VPN drops all the time.',                '2026-10-08 08:00', '2026-10-08 08:20', NULL,               NULL),
    -- 9
    (9,  1, 'Printer prints blank pages',      'Every page comes out empty.',            '2026-10-09 09:00', '2026-10-09 09:45', '2026-10-09 11:30', NULL),
    -- 10
    (13, 1, 'Scanner not working',             'Scan to email fails.',                   '2026-10-09 13:00', '2026-10-09 15:00', '2026-10-10 09:00', '2026-10-11 09:00'),
    -- 11
    (7,  1, 'Printer tray stuck, stupid thing','Tray will not open.',                    '2026-10-10 08:00', '2026-10-10 08:30', '2026-10-10 14:00', NULL),
    -- 12
    (13, 2, 'Cannot reach shared drive',       'Drive Z: is missing.',                   '2026-10-10 10:00', '2026-10-10 10:15', NULL,               NULL),
    -- 13
    (9,  3, 'Mailbox full',                    'Cannot receive new mail.',               '2026-10-11 09:00', '2026-10-11 09:20', '2026-10-11 10:00', NULL),
    -- 14
    (8,  4, 'Photoshop will not install',      'Install fails at 80 percent.',           '2026-10-11 11:00', '2026-10-11 11:40', NULL,               NULL),
    -- 15
    (10, 6, 'Locked out of account',           'Password reset link never arrives.',     '2026-10-12 08:00', '2026-10-12 08:10', '2026-10-12 09:30', '2026-10-13 09:00'),
    -- 16
    (11, 6, 'Suspicious email received',       'Looks like phishing, damn scammers.',    '2026-10-12 10:00', '2026-10-12 10:30', NULL,               NULL),
    -- 17
    (12, 5, 'Monitor flickers',                'Screen flickers every few minutes.',     '2026-10-13 09:00', '2026-10-13 10:30', '2026-10-14 08:00', '2026-10-15 08:00'),
    -- 18
    (14, 7, 'Desk phone has no dial tone',     'Phone dead since Monday.',               '2026-10-13 14:00', '2026-10-13 14:30', '2026-10-14 10:00', NULL),
    -- 19
    (6,  1, 'Printer toner leaking',           'Black toner on my hands.',               '2026-10-14 09:00', NULL,               NULL,               NULL),
    -- 20
    (9,  2, 'VPN will not connect from home',  'Error 809 on VPN.',                      '2026-10-14 10:00', '2026-10-14 10:20', NULL,               NULL),
    -- 21
    (11, 2, 'Whole office offline',            'Switch seems dead.',                     '2026-10-15 08:00', '2026-10-15 08:05', '2026-10-15 16:00', '2026-10-16 09:00'),
    -- 22
    (13, 4, 'Excel macro error',               'Run-time error 1004.',                   '2026-10-15 09:00', '2026-10-15 09:30', '2026-10-15 15:00', NULL),
    -- 23
    (7,  3, 'Calendar invites missing',        'Invites vanish from my calendar.',       '2026-10-16 09:00', '2026-10-16 09:10', NULL,               NULL),
    -- 24
    (8,  5, 'Laptop will not charge',          'Charger light is off.',                  '2026-10-16 10:00', '2026-10-16 11:00', '2026-10-16 16:00', NULL),
    -- 25
    (10, 4, 'Payroll app crashes',             'Crashes on login, this is crap.',        '2026-10-17 08:30', '2026-10-17 08:40', NULL,               NULL),
    -- 26
    (12, 1, 'Label printer misprints',         'Barcodes are cut off.',                  '2026-10-17 09:00', '2026-10-17 09:50', '2026-10-17 12:00', '2026-10-18 09:00'),
    -- 27
    (14, 7, 'Voicemail not working',           'Cannot retrieve messages.',              '2026-10-18 09:00', '2026-10-18 12:00', '2026-10-19 09:00', NULL),
    -- 28
    (2,  6, 'Need access to shared folder',    'Need read access to the Budget folder.', '2026-10-18 10:00', '2026-10-18 10:10', NULL,               NULL),
    -- 29 (older ticket from August, measured against the OLD Network target)
    (3,  2, 'Slow wifi in lobby',              'Wifi in the lobby is crawling.',         '2026-08-12 09:00', '2026-08-12 09:25', '2026-08-12 16:00', '2026-08-13 09:00');


INSERT INTO ticket_category_changes (ticket_id, old_category_id, new_category_id, changed_at) VALUES
    (6,  4, 5, '2026-10-06 09:30'),   -- Software -> Hardware
    (17, 4, 5, '2026-10-13 09:30'),   -- Software -> Hardware
    (12, 3, 4, '2026-10-10 10:20'),   -- Email -> Software
    (12, 4, 2, '2026-10-10 11:00'),   -- Software -> Network  (ticket 12 changed twice)
    (27, 5, 7, '2026-10-18 09:30'),   -- Hardware -> Phone
    (9,  5, 1, '2026-10-09 09:10'),   -- Hardware -> Printer
    (14, 5, 4, '2026-10-11 11:20'),   -- Hardware -> Software
    (20, 6, 2, '2026-10-14 10:10'),   -- Security -> Network
    (23, 4, 3, '2026-10-16 09:05'),   -- Software -> Email
    (24, 2, 5, '2026-10-16 10:20'),   -- Network  -> Hardware
    (25, 6, 4, '2026-10-17 08:36'),   -- Security -> Software
    (28, 4, 6, '2026-10-18 10:05');   -- Software -> Security


INSERT INTO ticket_status_changes (ticket_id, status_id, changed_at) VALUES
    (1, 1, '2026-10-01 09:00'), (1, 2, '2026-10-01 09:15'), (1, 4, '2026-10-01 12:00'),
    (2, 1, '2026-10-02 09:00'), (2, 2, '2026-10-02 09:10'), (2, 4, '2026-10-03 09:00'),
    (3, 1, '2026-10-03 10:00'), (3, 2, '2026-10-03 10:05'), (3, 3, '2026-10-03 11:00'),
    (4, 1, '2026-10-04 08:00'), (4, 2, '2026-10-04 08:20'), (4, 4, '2026-10-04 10:00'), (4, 5, '2026-10-05 09:00'),
    (5, 1, '2026-10-05 08:30'), (5, 2, '2026-10-05 09:00'),
    (6, 1, '2026-10-06 09:00'), (6, 2, '2026-10-06 10:00'),
    (7, 1, '2026-10-07 14:00'),
    (8, 1, '2026-10-08 08:00'), (8, 2, '2026-10-08 08:30'),
    (9,  1, '2026-10-09 09:00'), (9,  2, '2026-10-09 09:45'), (9,  4, '2026-10-09 11:30'),
    (10, 1, '2026-10-09 13:00'), (10, 2, '2026-10-09 15:00'), (10, 4, '2026-10-10 09:00'), (10, 5, '2026-10-11 09:00'),
    (11, 1, '2026-10-10 08:00'), (11, 2, '2026-10-10 08:30'), (11, 4, '2026-10-10 14:00'),
    (12, 1, '2026-10-10 10:00'), (12, 2, '2026-10-10 10:15'), (12, 3, '2026-10-10 15:00'),
    (13, 1, '2026-10-11 09:00'), (13, 2, '2026-10-11 09:20'), (13, 4, '2026-10-11 10:00'),
    (14, 1, '2026-10-11 11:00'), (14, 2, '2026-10-11 11:40'),
    (15, 1, '2026-10-12 08:00'), (15, 2, '2026-10-12 08:10'), (15, 4, '2026-10-12 09:30'), (15, 5, '2026-10-13 09:00'),
    (16, 1, '2026-10-12 10:00'), (16, 2, '2026-10-12 10:30'),
    (17, 1, '2026-10-13 09:00'), (17, 2, '2026-10-13 10:30'), (17, 4, '2026-10-14 08:00'), (17, 5, '2026-10-15 08:00'),
    (18, 1, '2026-10-13 14:00'), (18, 2, '2026-10-13 14:30'), (18, 4, '2026-10-14 10:00'),
    (19, 1, '2026-10-14 09:00'),
    (20, 1, '2026-10-14 10:00'), (20, 2, '2026-10-14 10:20'), (20, 3, '2026-10-14 11:00'),
    (21, 1, '2026-10-15 08:00'), (21, 2, '2026-10-15 08:05'), (21, 4, '2026-10-15 16:00'), (21, 5, '2026-10-16 09:00'),
    (22, 1, '2026-10-15 09:00'), (22, 2, '2026-10-15 09:30'), (22, 4, '2026-10-15 15:00'),
    (23, 1, '2026-10-16 09:00'), (23, 2, '2026-10-16 09:10'),
    (24, 1, '2026-10-16 10:00'), (24, 2, '2026-10-16 11:00'), (24, 4, '2026-10-16 16:00'),
    (25, 1, '2026-10-17 08:30'), (25, 2, '2026-10-17 08:40'),
    (26, 1, '2026-10-17 09:00'), (26, 2, '2026-10-17 09:50'), (26, 4, '2026-10-17 12:00'), (26, 5, '2026-10-18 09:00'),
    (27, 1, '2026-10-18 09:00'), (27, 2, '2026-10-18 12:00'), (27, 4, '2026-10-19 09:00'),
    (28, 1, '2026-10-18 10:00'), (28, 2, '2026-10-18 10:10'),
    (29, 1, '2026-08-12 09:00'), (29, 2, '2026-08-12 09:25'), (29, 4, '2026-08-12 16:00'), (29, 5, '2026-08-13 09:00');


INSERT INTO ticket_assignments (ticket_id, technician_id, assigned_at) VALUES
    (1,  1,  '2026-10-01 09:15'),   -- 1
    (2,  1,  '2026-10-02 09:10'),   -- 2
    (2,  2,  '2026-10-02 15:00'),   -- 3  (ticket 2 reassigned once)
    (3,  3,  '2026-10-03 10:05'),   -- 4
    (4,  4,  '2026-10-04 08:20'),   -- 5
    (5,  5,  '2026-10-05 09:00'),   -- 6
    (5,  6,  '2026-10-06 09:00'),   -- 7
    (5,  5,  '2026-10-07 09:00'),   -- 8  (ticket 5 reassigned twice)
    (6,  2,  '2026-10-06 10:00'),   -- 9
    (6,  5,  '2026-10-07 11:00'),   -- 10 (after escalation)
    (8,  3,  '2026-10-08 08:30'),   -- 11
    (8,  5,  '2026-10-08 14:00'),   -- 12 (after escalation)
    (9,  1,  '2026-10-09 09:30'),   -- 13
    (10, 2,  '2026-10-09 14:30'),   -- 14
    (11, 1,  '2026-10-10 08:20'),   -- 15
    (12, 10, '2026-10-10 10:10'),   -- 16 Bravo tech, escalated to Delta
    (12, 8,  '2026-10-10 12:00'),   -- 17 Delta tech takes over
    (13, 4,  '2026-10-11 09:10'),   -- 18
    (14, 11, '2026-10-11 11:30'),   -- 19 ticket 14: reassigned twice (ties with ticket 5)
    (14, 6,  '2026-10-12 09:00'),   -- 20
    (14, 11, '2026-10-13 09:00'),   -- 21
    (15, 7,  '2026-10-12 08:05'),   -- 22
    (16, 3,  '2026-10-12 10:20'),   -- 23 Bravo tech, escalated to Delta
    (16, 7,  '2026-10-12 14:00'),   -- 24
    (17, 9,  '2026-10-13 10:00'),   -- 25 Alpha tech, escalated to Delta
    (17, 8,  '2026-10-13 15:00'),   -- 26
    (18, 10, '2026-10-13 14:20'),   -- 27
    (20, 10, '2026-10-14 10:15'),   -- 28
    (21, 4,  '2026-10-15 08:03'),   -- 29 Bravo tech, escalated to Delta
    (21, 7,  '2026-10-15 11:00'),   -- 30
    (22, 5,  '2026-10-15 09:20'),   -- 31
    (23, 10, '2026-10-16 09:05'),   -- 32
    (24, 9,  '2026-10-16 10:30'),   -- 33
    (25, 5,  '2026-10-17 08:35'),   -- 34
    (26, 1,  '2026-10-17 09:30'),   -- 35
    (27, 10, '2026-10-18 11:30'),   -- 36
    (28, 7,  '2026-10-18 10:05'),   -- 37
    (29, 3,  '2026-08-12 09:10');   -- 38


INSERT INTO ticket_escalations (ticket_assignment_id, team_id, escalated_at) VALUES
    (9,  3, '2026-10-07 10:30'),   -- ticket 6  (Hardware) Alpha   -> Charlie
    (11, 3, '2026-10-08 13:30'),   -- ticket 8  (Network)  Bravo   -> Charlie
    (16, 4, '2026-10-10 11:30'),   -- ticket 12 (Network)  Bravo   -> Delta
    (23, 4, '2026-10-12 13:30'),   -- ticket 16 (Security) Bravo   -> Delta
    (25, 4, '2026-10-13 14:30'),   -- ticket 17 (Hardware) Alpha   -> Delta
    (29, 4, '2026-10-15 10:30'),   -- ticket 21 (Network)  Bravo   -> Delta
    (4,  4, '2026-10-03 11:30'),   -- ticket 3  (Network)  Bravo   -> Delta
    (19, 1, '2026-10-11 13:00'),   -- ticket 14 (Software) Charlie -> Alpha
    (28, 4, '2026-10-14 11:30'),   -- ticket 20 (Network)  Bravo   -> Delta
    (31, 5, '2026-10-15 13:00'),   -- ticket 22 (Software) Charlie -> Echo
    (34, 5, '2026-10-17 09:30'),   -- ticket 25 (Software) Charlie -> Echo
    (36, 4, '2026-10-18 13:00');   -- ticket 27 (Phone)    Bravo   -> Delta


INSERT INTO communication_logs (ticket_id, user_id, technician_id, sent_by, sent_at, body) VALUES
    (1,  1,    NULL, 'user',       '2026-10-01 09:05', 'The printer on floor 2 keeps jamming.'),
    (1,  NULL, 1,    'technician', '2026-10-01 09:30', 'I will come by and check the rollers.'),
    (2,  2,    NULL, 'user',       '2026-10-02 09:05', 'This printer is useless, it is offline again.'),
    (3,  1,    NULL, 'user',       '2026-10-03 10:02', 'Wifi is completely down for us.'),
    (3,  NULL, 3,    'technician', '2026-10-03 11:00', 'Can you tell me which room you are in?'),
    (5,  4,    NULL, 'user',       '2026-10-05 08:35', 'Excel crashed again, this is stupid.'),
    (5,  NULL, 6,    'technician', '2026-10-06 09:30', 'Weird. This is a crap bug, I will dig in.'),
    (8,  3,    NULL, 'user',       '2026-10-08 08:10', 'VPN keeps dropping.'),
    (10, 13,   NULL, 'user',       '2026-10-09 13:10', 'The scanner is garbage, I am sick of this damn thing.'),
    (10, NULL, 2,    'technician', '2026-10-09 15:00', 'Replaced the cable. Please test again.'),
    (11, 7,    NULL, 'user',       '2026-10-10 08:10', 'The tray will not budge at all.'),
    (12, 13,   NULL, 'user',       '2026-10-10 10:05', 'Which drive letter should it be?'),
    (12, NULL, 10,   'technician', '2026-10-10 10:15', 'Can you confirm you are on the office network?'),
    (14, 8,    NULL, 'user',       '2026-10-11 11:10', 'Still failing after the restart.'),
    (14, NULL, 6,    'technician', '2026-10-12 09:30', 'I scrapped the cache and am trying a clean install.'),
    (16, NULL, 3,    'technician', '2026-10-12 10:25', 'Do not click anything, forwarding to the security team.'),
    (20, 9,    NULL, 'user',       '2026-10-14 10:05', 'Error 809 again.'),
    (20, NULL, 10,   'technician', '2026-10-14 10:20', 'Usually a router setting, I will check.'),
    (22, NULL, 5,    'technician', '2026-10-15 09:35', 'We can scrap the macro and rebuild it.'),
    (25, 10,   NULL, 'user',       '2026-10-17 08:35', 'App crashes on login, this is crap.'),
    (25, NULL, 5,    'technician', '2026-10-17 08:45', 'Stupid bug in the latest build, sorry about that.'),
    (27, 14,   NULL, 'user',       '2026-10-18 09:10', 'Voicemail still not working, so stupid.'),
    (28, 2,    NULL, 'user',       '2026-10-18 10:15', 'Thanks for the quick reply.'),
    (29, 3,    NULL, 'user',       '2026-08-12 09:05', 'Wifi in the lobby is crawling.');