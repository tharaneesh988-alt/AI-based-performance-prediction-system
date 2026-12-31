@echo off
title Student Performance Prediction System - MariaDB Server
set "MARIA_DIR=%LOCALAPPDATA%\Programs\mariadb"
if not exist "%MARIA_DIR%\bin\mariadbd.exe" (
  echo [ERROR] MariaDB not found at "%MARIA_DIR%".
  pause
  exit /b 1
)
echo Starting MariaDB (MySQL-compatible) server on 127.0.0.1:3306 ...
"%MARIA_DIR%\bin\mariadbd.exe" --defaults-file="%MARIA_DIR%\my.ini" --console
