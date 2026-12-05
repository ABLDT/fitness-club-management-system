-- Fitness Club Management System
-- Parts 5-6: Roles and group membership
-- Run once as an administrator on a fresh PostgreSQL instance,
-- before importing database.sql. Table privileges are in database.sql.
-- No passwords are included. Set passwords locally if login is needed.

BEGIN;

-- Group roles
CREATE ROLE gym_managers WITH NOLOGIN CREATEDB NOCREATEROLE NOSUPERUSER INHERIT;
CREATE ROLE gym_staff WITH NOLOGIN NOCREATEDB NOCREATEROLE NOSUPERUSER INHERIT;

-- User roles
CREATE ROLE manager_daulet WITH LOGIN NOCREATEDB NOCREATEROLE NOSUPERUSER INHERIT;
CREATE ROLE manager_bexeiit WITH LOGIN NOCREATEDB NOCREATEROLE NOSUPERUSER INHERIT;
CREATE ROLE staff_aliya WITH LOGIN NOCREATEDB NOCREATEROLE NOSUPERUSER INHERIT;
CREATE ROLE staff_ruslan WITH LOGIN NOCREATEDB NOCREATEROLE NOSUPERUSER INHERIT;

-- Group membership
GRANT gym_managers TO manager_daulet, manager_bexeiit;
GRANT gym_staff TO staff_aliya, staff_ruslan;

COMMIT;
