@echo off
echo Starting Weather ML System...

start "Flask Backend" cmd /k "cd backend && python -m venv venv && venv\Scripts\activate && pip install -r requirements.txt && python app.py"

timeout /t 3 /nobreak >nul

start "React Frontend" cmd /k "cd frontend && npm install && npm start"

echo Both servers starting...
echo Backend: http://localhost:5000
echo Frontend: http://localhost:3000
pause
