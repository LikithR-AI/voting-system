CREATE DATABASE IF NOT EXISTS voting_system;

DROP USER IF EXISTS 'voting_user'@'localhost';
DROP USER IF EXISTS 'voting_user'@'127.0.0.1';

CREATE USER 'voting_user'@'localhost' IDENTIFIED BY 'voting123';
CREATE USER 'voting_user'@'127.0.0.1' IDENTIFIED BY 'voting123';

GRANT ALL PRIVILEGES ON voting_system.* TO 'voting_user'@'localhost';
GRANT ALL PRIVILEGES ON voting_system.* TO 'voting_user'@'127.0.0.1';

FLUSH PRIVILEGES;
