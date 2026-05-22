# How To Run

## Login Details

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

These are loaded from `database/seed.sql`.

## First Time Database Setup

Run from the project folder:

```bash
cd /home/likes/Downloads/voting-system

sudo systemctl enable --now mariadb
sudo mariadb < database/setup-user.sql
mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/schema.sql
mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/seed.sql
```

If you imported the seed more than once before the latest schema changes, reset the demo database first:

```bash
mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/reset.sql
mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/schema.sql
mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/seed.sql
```

The project is already configured to use:

```env
DB_HOST=127.0.0.1
DB_USER=voting_user
DB_PASSWORD=voting123
DB_NAME=voting_system
```

## Start The App

```bash
cd /home/likes/Downloads/voting-system
./run.sh
```

If port `8000` is busy, `run.sh` automatically tries the next free port.

Open:

```text
http://localhost:8000/frontend/pages/index.html
```

Admin:

```text
http://localhost:8000/frontend/pages/admin/login.html
```

## Full Test Flow

1. Register a new voter from:

```text
http://localhost:8000/frontend/pages/register.html
```

2. Select a state and constituency from the dropdowns.
3. After registration, the demo OTP appears on screen and also prints in the backend terminal.
4. Verify OTP.
5. Login with the new Voter ID and password.
6. Select a candidate or NOTA and submit the vote.
7. The vote is stored in the `votes` table and the voter is marked as voted in `voters`.
8. Login again with the same voter to confirm double voting is blocked.
9. View results at:

```text
http://localhost:8000/frontend/pages/results.html
```

10. View admin dashboard and full results at:

```text
http://localhost:8000/frontend/pages/admin/login.html
```
