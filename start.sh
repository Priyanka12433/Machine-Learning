#!/bin/bash
echo "🌦️  Starting Weather ML System..."

# Start backend
cd backend
python -m venv venv 2>/dev/null || true
source venv/bin/activate
pip install -r requirements.txt -q
python app.py &
BACKEND_PID=$!
echo "✅ Backend started (PID $BACKEND_PID) on http://localhost:5000"

# Start frontend
cd ../frontend
npm install -q
npm start &
FRONTEND_PID=$!
echo "✅ Frontend started (PID $FRONTEND_PID) on http://localhost:3000"

echo ""
echo "🚀 Both servers running. Press Ctrl+C to stop."
wait
