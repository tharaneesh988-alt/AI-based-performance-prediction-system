@echo off
title Student Performance Prediction System - React Frontend
set "PATH=%LOCALAPPDATA%\Programs\nodejs;%PATH%"
cd /d "%~dp0frontend"
echo Starting Vite dev server on http://localhost:5173 ...
call npm.cmd run dev
