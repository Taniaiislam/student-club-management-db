-- Students Table
CREATE TABLE Students (
  student_id VARCHAR(13) NOT NULL,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  major VARCHAR(50) NOT NULL,
  year_of_enrollment YEAR NOT NULL,
  semester VARCHAR(10),
  password VARCHAR(255) NOT NULL,
  PRIMARY KEY (student_id),
  UNIQUE (email)
);

-- Semester Table
CREATE TABLE semester (
  semester VARCHAR(10) NOT NULL,
  PRIMARY KEY (semester)
);

-- Admins Table
CREATE TABLE Admins (
  admin_id INT NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  password VARCHAR(255) NOT NULL,
  phone_number VARCHAR(15) NOT NULL,
  PRIMARY KEY (admin_id),
  UNIQUE (email)
);

-- Notifications Table
CREATE TABLE Notifications (
  notification_id INT NOT NULL AUTO_INCREMENT,
  message VARCHAR(500) NOT NULL,
  is_read BOOLEAN NOT NULL DEFAULT FALSE,
  created_at DATETIME NOT NULL,
  student_id VARCHAR(13),
  PRIMARY KEY (notification_id),
  FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Clubs Table
CREATE TABLE Clubs (
  club_id INT NOT NULL AUTO_INCREMENT,
  club_name VARCHAR(100) NOT NULL,
  club_type VARCHAR(50) NOT NULL,
  description VARCHAR(500),
  admin_id INT NOT NULL,
  PRIMARY KEY (club_id),
  FOREIGN KEY (admin_id) REFERENCES Admins(admin_id) ON UPDATE CASCADE ON DELETE CASCADE
);

-- Events Table
CREATE TABLE Events (
  event_id INT NOT NULL AUTO_INCREMENT,
  event_name VARCHAR(100) NOT NULL,
  event_type VARCHAR(50) NOT NULL,
  description VARCHAR(500),
  location VARCHAR(100) NOT NULL,
  date DATE NOT NULL,
  club_id INT,
  PRIMARY KEY (event_id),
  FOREIGN KEY (club_id) REFERENCES Clubs(club_id) ON DELETE CASCADE
);

-- Event Attendance Table
CREATE TABLE Event_Attendance (
  attendance_id INT NOT NULL AUTO_INCREMENT,
  attendance_status BOOLEAN NOT NULL,
  event_id INT,
  student_id VARCHAR(13),
  PRIMARY KEY (attendance_id),
  FOREIGN KEY (event_id) REFERENCES Events(event_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Roles Table
CREATE TABLE Roles (
  role_name VARCHAR(50) NOT NULL,
  PRIMARY KEY (role_name)
);

-- Club Members Table
CREATE TABLE Club_Members (
  membership_id INT NOT NULL AUTO_INCREMENT,
  joined_date DATE NOT NULL,
  role_name VARCHAR(50) DEFAULT 'Member',
  club_id INT,
  student_id VARCHAR(13),
  PRIMARY KEY (membership_id, club_id, student_id, role_name),
  FOREIGN KEY (club_id) REFERENCES Clubs(club_id) ON DELETE CASCADE,
  FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (role_name) REFERENCES Roles(role_name)
);

-- Meetings Table
CREATE TABLE Meetings (
  meeting_id INT NOT NULL AUTO_INCREMENT,
  date DATE,
  time TIME,
  agenda VARCHAR(500) NOT NULL,
  club_id INT,
  PRIMARY KEY (meeting_id),
  FOREIGN KEY (club_id) REFERENCES Clubs(club_id) ON DELETE CASCADE
);

-- Participation History Table
CREATE TABLE Participation_History (
  participation_date DATE NOT NULL,
  participation_id INT NOT NULL AUTO_INCREMENT,
  description VARCHAR(500),
  club_id INT,
  event_id INT,
  student_id VARCHAR(13),
  PRIMARY KEY (Participation_id, club_id, event_id, student_id),
  FOREIGN KEY (club_id) REFERENCES Clubs(club_id),
  FOREIGN KEY (event_id) REFERENCES Events(event_id),
  FOREIGN KEY (student_id) REFERENCES Students(student_id)
);




