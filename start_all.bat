@echo off
echo Launching Student Performance Prediction System...
start "SPPS - MariaDB" "%~dp0start_db.bat"
timeout /t 4 /nobreak >nul
start "SPPS - Flask Backend" "%~dp0start_backend.bat"
timeout /t 3 /nobreak >nul
start "SPPS - React Frontend" "%~dp0start_frontend.bat"
echo.
echo All services launched!
echo   Frontend: http://localhost:5173
echo   Backend:  http://127.0.0.1:5000/api/health
echo   Database: 127.0.0.1:3306 (student_performance_db)
echo.
pause
