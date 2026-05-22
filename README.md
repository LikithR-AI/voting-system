# Bharat Vote - Online Voting System

A full-stack demo voting system with voter registration, OTP verification, login, vote casting, live results, and an admin dashboard.

## Features

- Voter registration with validation
- OTP verification and resend OTP
- Voter login with JWT authentication
- Constituency-based candidate listing
- One vote per verified voter
- NOTA support
- Votes stored in MariaDB
- Live voter results page
- Admin login, dashboard, voters list, candidates list, and full results
- Futuristic animated frontend UI

## Tech Stack

- Frontend: HTML, CSS, JavaScript
- Backend: Node.js, Express
- Database: MariaDB / MySQL
- Auth: JWT, bcrypt

## Default Logins

Voter:

```text
Voter ID: KAR1234567
Password: password
```

Admin:

```text
Username: admin
Password: password
```

## Database Setup

Create the database user:

```bash
sudo mariadb
```

Then run:

```sql
CREATE DATABASE IF NOT EXISTS voting_system;

DROP USER IF EXISTS 'voting_user'@'localhost';
DROP USER IF EXISTS 'voting_user'@'127.0.0.1';

CREATE USER 'voting_user'@'localhost' IDENTIFIED BY 'voting123';
CREATE USER 'voting_user'@'127.0.0.1' IDENTIFIED BY 'voting123';

GRANT ALL PRIVILEGES ON voting_system.* TO 'voting_user'@'localhost';
GRANT ALL PRIVILEGES ON voting_system.* TO 'voting_user'@'127.0.0.1';

FLUSH PRIVILEGES;
EXIT;
```

Import schema and seed data:

```bash
cd /home/likith/voting-system
mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/schema.sql
mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/seed.sql
```

## Environment

The backend uses [backend/.env](backend/.env):

```env
DB_HOST=127.0.0.1
DB_USER=voting_user
DB_PASSWORD=voting123
DB_NAME=voting_system
JWT_SECRET=india_voting_secret-2024
PORT=5000
```

## Run

Start backend and frontend together:

```bash
cd /home/likith/voting-system
./run.sh
```

Open:

```text
http://localhost:8000/frontend/pages/index.html
```

Admin:

```text
http://localhost:8000/frontend/pages/admin/login.html
```

If port `8000` is busy, `run.sh` automatically chooses the next free port.

## Test Flow

1. Open the homepage.
2. Register a new voter.
3. Select state and constituency from the dropdowns.
4. After registration, the demo OTP appears on screen and also prints in the backend terminal.
5. Verify OTP.
6. Login with the new voter ID and password.
7. Select a candidate or NOTA.
8. Submit vote.
9. Check results.
10. Login again with the same voter to confirm double voting is blocked.
11. Login as admin to view dashboard, voters, candidates, and full results.

## Share On Same Wi-Fi

Find your local IP:

```bash
ip addr
```

Open from another device on the same network:

```text
http://YOUR_LOCAL_IP:8000/frontend/pages/index.html
```

Example:

```text
http://192.168.1.45:8000/frontend/pages/index.html
```

The backend must also be reachable on port `5000`.

## Useful URLs

```text
Frontend:      http://localhost:8000/frontend/pages/index.html
Voter Login:   http://localhost:8000/frontend/pages/login.html
Register:      http://localhost:8000/frontend/pages/register.html
Results:       http://localhost:8000/frontend/pages/results.html
Admin Login:   http://localhost:8000/frontend/pages/admin/login.html
Backend API:   http://localhost:5000
```

## Notes

- This is a demo project, not a production election system.
- OTP is shown on screen for easy testing.
- Sample votes are included in `database/seed.sql`.
- Voting is handled in a database transaction so the vote insert and voter status update happen together.
