#!/bin/bash
# Install frontend and backend dependencies. Creates ./venv if it doesn't exist.
set -e
cd "$(dirname "$0")"
ROOT=$(pwd)
VENV="$ROOT/venv"

echo "Installing frontend dependencies..."
(cd frontend && npm install)

if [ ! -f "$VENV/bin/activate" ]; then
    echo "Creating virtual environment at $VENV..."
    python3 -m venv "$VENV"
fi
source "$VENV/bin/activate"

echo "Installing backend dependencies..."
for service in services/*_service; do
    echo "Installing dependencies for $service..."
    python -m pip install -r "$service/requirements.txt"
done

echo "All dependencies have been installed successfully!"
