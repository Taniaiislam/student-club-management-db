-- Fictional sample data
INSERT INTO semester VALUES ('Fall'), ('Spring'), ('Summer');
INSERT INTO Roles VALUES ('President'), ('Vice-president'), ('Treasurer'), ('Member');
INSERT INTO Admins (name, email, password, phone_number)
VALUES ('Demo Admin', 'admin@example.com', 'not-a-real-hash', '00000000000');
INSERT INTO Students VALUES
('2000-0-00-001', 'Demo Student', 'student@example.com', 'CSE', 2023, 'Fall', 'not-a-real-hash');
INSERT INTO Clubs (club_name, club_type, description, admin_id)
VALUES ('Robotics', 'Technology', 'Sample club', 1);
INSERT INTO Events (event_name, event_type, description, location, date, club_id)
VALUES ('Tech Meetup', 'Workshop', 'Sample event', 'Main Hall', '2025-02-15', 1);
INSERT INTO Club_Members (joined_date, club_id, student_id) VALUES ('2025-01-20', 1, '2000-0-00-001');
INSERT INTO Event_Attendance (attendance_status, event_id, student_id) VALUES (TRUE, 1, '2000-0-00-001');
INSERT INTO Meetings (date, time, agenda, club_id) VALUES ('2025-02-01', '10:00', 'Plan events', 1);
INSERT INTO Notifications (message, created_at, student_id) VALUES ('New event: Tech Meetup', '2025-01-23 09:00', '2000-0-00-001');
