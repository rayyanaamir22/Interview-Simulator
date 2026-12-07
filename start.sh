#!/bin/bash
# Start the frontend and all backend services in this terminal.
# Output is prefixed per service. Press Ctrl+C to stop everything.
set -u
cd "$(dirname "$0")"
ROOT=$(pwd)
VENV="$ROOT/venv"

if [ ! -f "$VENV/bin/activate" ]; then
    echo "No virtual environment at $VENV. Run ./install.sh first." >&2
    exit 1
fi
source "$VENV/bin/activate"

PIDS=()
# Kill a process and all of its descendants (uvicorn reloader workers, npm -> vite).
kill_tree() {
    local child
    for child in $(pgrep -P "$1"); do
        kill_tree "$child"
    done
    kill "$1" 2>/dev/null
}
cleanup() {
    trap - INT TERM
    echo ""
    echo "Stopping all services..."
    for pid in "${PIDS[@]}"; do
        kill_tree "$pid"
    done
    wait 2>/dev/null
    exit 0
}
trap cleanup INT TERM

# run <label> <dir> <command...>
# $! is the service process itself; output goes through sed to add a [label] prefix.
run() {
    local label=$1 dir=$2
    shift 2
    (cd "$ROOT/$dir" && exec "$@") > >(sed -u "s/^/[$label] /") 2>&1 &
    PIDS+=($!)
}

# Ports here are the source of truth for the project.
run structure   services/structure_service   env PYTHONPATH=. uvicorn src.main:app --host 0.0.0.0 --port 8001 --reload
run user        services/user_service        env PYTHONPATH=. uvicorn src.main:app --host 0.0.0.0 --port 8002 --reload
run db          services/db_service          env PYTHONPATH=. uvicorn src.main:app --host 0.0.0.0 --port 8003 --reload
run interaction services/interaction_service env PYTHONPATH=. uvicorn src.main:app --host 0.0.0.0 --port 8004 --reload
run frontend    frontend                     npm run dev

echo "Frontend:            http://localhost:5173"
echo "Structure Service:   http://localhost:8001/docs"
echo "User Service:        http://localhost:8002/docs"
echo "DB Service:          http://localhost:8003/docs"
echo "Interaction Service: http://localhost:8004/docs"
echo "Press Ctrl+C to stop all services."

wait
