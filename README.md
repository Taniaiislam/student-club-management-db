# Student Club Management Database

A MySQL/MariaDB database for managing student clubs, members, events, meetings, attendance and notifications.

Team of four, CSE302 (Database Systems), East West University, Fall 2024.

## What's inside
- `schema.sql`: tables with primary and foreign keys
- `views.sql`: views for students, admins, clubs, events, attendance and unread notifications
- `seed.sql`: fictional sample data

## Run it
```bash
mariadb -e "CREATE DATABASE club_db"
mariadb club_db < schema.sql
mariadb club_db < views.sql
mariadb club_db < seed.sql
```

## My role
I documented the student and role entities and several relationships, and wrote some of the SQL queries.
