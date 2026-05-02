-- 1. Make school_id optional (since Clubs don't always belong to one specific school)
ALTER TABLE events ALTER COLUMN school_id DROP NOT NULL;

-- 2. Add the new venue and description columns
ALTER TABLE events ADD COLUMN IF NOT EXISTS venue VARCHAR(150);
ALTER TABLE events ADD COLUMN IF NOT EXISTS description TEXT;

-- 3. Insert some sample Upcoming Events (with Venues and Descriptions)
INSERT INTO events (
    event_code, event_name, school_id, department_id, category_id, event_date,
    conducted_by_type, club_id, organizer_name, participation_mode, is_competition, event_status, venue, description
) VALUES
('EVT-UP-001', 'AI & Future Tech Summit 2026', 1, 1, 1, '2026-10-15', 'Department', NULL, 'Dept of Computer Science', 'Solo', FALSE, 'Published', 'Main Auditorium', 'A massive summit exploring the future of artificial intelligence, featuring keynote speakers from top tech firms and live demonstrations.'),
('EVT-UP-002', 'Inter-College Dance Battle', NULL, NULL, 4, '2026-11-05', 'Club', 2, 'Dance Club', 'Group', TRUE, 'Published', 'Open Air Theater (OAT)', 'The ultimate dance showdown! Colleges from across the state compete for the grand prize. Food stalls and DJ night included.'),
('EVT-UP-003', 'Annual Athletic Meet', NULL, NULL, 3, '2026-12-01', 'Club', 5, 'Sports Club', 'Solo', TRUE, 'Published', 'Campus Stadium', 'Three days of intense track and field events. Register now to represent your department and win the overall championship trophy!'),
('EVT-UP-004', 'Robotics & Drone Workshop', 1, 2, 2, '2026-09-20', 'Department', NULL, 'Dept of Electronics', 'Group', FALSE, 'Published', 'Robotics Lab, Block B', 'Hands-on workshop on building line-following and autonomous drones. No prior experience required. Kits will be provided.'),
('EVT-UP-005', 'Moot Court Finals', 4, 12, 6, '2026-11-20', 'Department', NULL, 'School of Law', 'Group', TRUE, 'Published', 'Law Seminar Hall', 'The final round of the intra-college moot court competition. Open for all students to attend and observe the proceedings.');

-- 4. Add Office of Student Affairs to the Schools list
INSERT INTO schools (school_code, school_name) VALUES ('OSA', 'Office of Student Affairs');
