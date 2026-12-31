
-- Views
CREATE VIEW View_Students AS
SELECT 
    student_id,
    name,
    email,
    major,
    year_of_enrollment,
    semester
FROM Students;



CREATE VIEW View_Admins AS
SELECT 
    admin_id,
    name,
    email
FROM Admins;


CREATE VIEW View_Clubs AS
SELECT 
    club_id,
    club_name,
    club_type,
    description
FROM Clubs;


CREATE VIEW View_Events AS
SELECT 
    event_id,
    event_name,
    event_type,
    description,
    location,
    date
FROM Events;



CREATE VIEW View_Event_Attendance AS
SELECT 
    ea.attendance_id,
    ea.attendance_status,
    e.event_name,
    s.name AS student_name
FROM Event_Attendance ea
JOIN Events e ON ea.event_id = e.event_id
JOIN Students s ON ea.student_id = s.student_id;



CREATE VIEW View_Notifications AS
SELECT 
    notification_id,
    message,
    is_read,
    created_at,
    student_id
FROM Notifications
WHERE is_read = FALSE;