# 🤖 Interview-Simulator
AI-powered job interview simulation. Get highly personalized feedback about conversational flow, tone, appearance, and many more.

## 🚀 Quick Start
The easiest way to start all services is using the provided script:

```bash
# Make the scripts executable (only needed once)
chmod +x install.sh start.sh

./install.sh  # creates ./venv and installs all dependencies; rerun when dependencies change
./start.sh    # starts every service in this terminal; Ctrl+C stops them all
```

This will:
- Install all frontend dependencies
- Create a `venv` virtual environment (if missing) and install all backend dependencies into it
- Start all services in the current terminal, with each line of output prefixed by its service name
- Frontend will be available at http://localhost:5173
- API docs will be available at their respective ports (see below)

## 🛑 Stopping Services
Press Ctrl+C in the terminal running `./start.sh` to stop every service.

If something is left running (for example, after closing the terminal), run:

```bash
pkill -f "uvicorn|npm run dev"
```

## 🔧 Manual Setup (Alternative)
If you prefer to start services individually or need to run them separately:

### 🎨 Frontend
```bash
cd frontend
npm install
npm run dev
# Frontend will be available at http://localhost:5173
```

### ⚙️ Backend Services

### 👤 User Service
```bash
cd services/user_service
pip install -r requirements.txt
PYTHONPATH=$(pwd) uvicorn src.main:app --host 0.0.0.0 --port 8002
# API docs available at http://localhost:8002/docs
```

### 💾 Database Service
```bash
cd services/db_service
pip install -r requirements.txt
PYTHONPATH=$(pwd) uvicorn src.main:app --host 0.0.0.0 --port 8003
# API docs available at http://localhost:8003/docs
```

### 🏗️ Structure Service
```bash
cd services/structure_service
pip install -r requirements.txt
PYTHONPATH=$(pwd) uvicorn src.main:app --host 0.0.0.0 --port 8001
# API docs available at http://localhost:8001/docs
```

### 💬 Interaction Service
```bash
cd services/interaction_service
pip install -r requirements.txt
PYTHONPATH=$(pwd) uvicorn src.main:app --host 0.0.0.0 --port 8004
# API docs available at http://localhost:8004/docs
```

## 📋 Prerequisites
- Node.js and npm for frontend
- Python 3.8+ and pip for backend services
- Each service should be run in a separate terminal window (handled automatically by the startup script)

## 🗺️ Roadmap
See [plan.md](plan.md) for the implementation status and roadmap. Each major directory also has its own `plan.md`.