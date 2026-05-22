#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$ROOT_DIR/backend/.env"

if [ ! -f "$ENV_FILE" ]; then
  echo "Missing backend/.env"
  exit 1
fi

if grep -q "DB_PASSWORD=your_password_here" "$ENV_FILE"; then
  echo "Please update DB_PASSWORD in backend/.env before running."
  echo "Example: DB_PASSWORD=your_mariadb_password"
  exit 1
fi

echo "Starting backend on http://localhost:5000"
cd "$ROOT_DIR/backend"
BACKEND_LOG="$ROOT_DIR/backend/backend.log"
: > "$BACKEND_LOG"

if ! command -v npm >/dev/null 2>&1; then
  echo "npm was not found. Install Node.js, then run ./run.sh again."
  exit 1
fi

npm start > "$BACKEND_LOG" 2>&1 &
BACKEND_PID=$!

cleanup() {
  kill "$BACKEND_PID" 2>/dev/null || true
}
trap cleanup EXIT

cd "$ROOT_DIR"

echo "Waiting for backend..."
for _ in {1..20}; do
  if ! kill -0 "$BACKEND_PID" 2>/dev/null; then
    echo "Backend failed to start. Last backend logs:"
    tail -n 40 "$BACKEND_LOG"
    exit 1
  fi

  if python3 - <<'PY'
import sys
import urllib.request

try:
    with urllib.request.urlopen("http://127.0.0.1:5000/", timeout=1) as response:
        sys.exit(0 if response.status == 200 else 1)
except Exception:
    sys.exit(1)
PY
  then
    echo "Backend is ready."
    break
  fi

  sleep 1
done

if ! python3 - <<'PY'
import sys
import urllib.request

try:
    with urllib.request.urlopen("http://127.0.0.1:5000/", timeout=1) as response:
        sys.exit(0 if response.status == 200 else 1)
except Exception:
    sys.exit(1)
PY
then
  echo "Backend did not become reachable on http://localhost:5000."
  echo "Last backend logs:"
  tail -n 40 "$BACKEND_LOG"
  exit 1
fi

if ! python3 - <<'PY'
import sys
import urllib.request

try:
    with urllib.request.urlopen("http://127.0.0.1:5000/api/health", timeout=3) as response:
        sys.exit(0 if response.status == 200 else 1)
except Exception:
    sys.exit(1)
PY
then
  echo "Backend is running, but the database connection failed."
  echo "Check that MariaDB is running, database 'voting_system' exists, and backend/.env has the correct DB_USER and DB_PASSWORD."
  echo
  echo "On Arch Linux, try:"
  echo "  sudo systemctl enable --now mariadb"
  echo "  sudo mariadb < database/setup-user.sql"
  echo "  mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/schema.sql"
  echo "  mariadb -h 127.0.0.1 -u voting_user -pvoting123 voting_system < database/seed.sql"
  echo "  ./run.sh"
  echo
  echo "Health response:"
  python3 - <<'PY' || true
import urllib.error
import urllib.request

try:
    with urllib.request.urlopen("http://127.0.0.1:5000/api/health", timeout=3) as response:
        print(response.read().decode())
except urllib.error.HTTPError as err:
    print(err.read().decode())
except Exception as err:
    print(err)
PY
  exit 1
fi

PORT="${FRONTEND_PORT:-8000}"
while python3 - "$PORT" <<'PY'
import socket
import sys

port = int(sys.argv[1])
with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
    sys.exit(0 if sock.connect_ex(("127.0.0.1", port)) == 0 else 1)
PY
do
  PORT=$((PORT + 1))
done

echo "Starting frontend on http://localhost:$PORT"
echo
echo "Open:       http://localhost:$PORT/frontend/pages/index.html"
echo "Admin:      http://localhost:$PORT/frontend/pages/admin/login.html"
echo
echo "Voter login: KAR1234567 / password"
echo "Admin login: admin / password"
echo
echo "Press Ctrl+C to stop both servers."

python3 -m http.server "$PORT"
