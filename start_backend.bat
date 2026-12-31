@echo off
title Student Performance Prediction System - Flask Backend
cd /d "%~dp0backend"
if not exist ".venv\Scripts\python.exe" (
  echo [ERROR] Python virtualenv not found at backend\.venv
  pause
  exit /b 1
)
echo Starting Flask API on http://127.0.0.1:5000 ...
".venv\Scripts\python.exe" app.py
