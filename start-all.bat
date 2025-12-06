@echo off
echo ========================================
echo Starting CRUD Application
echo ========================================
echo.

echo [1/3] Starting MySQL Database...
docker-compose up -d
if %errorlevel% neq 0 (
    echo Error: Failed to start MySQL. Make sure Docker Desktop is running.
    pause
    exit /b 1
)
echo MySQL started successfully!
echo.

echo [2/3] Waiting for MySQL to be ready...
timeout /t 10 /nobreak >nul
echo.

echo [3/3] Starting Backend and Frontend...
echo.
echo Opening Backend in new window...
start "Backend Server" cmd /k "cd backend && mvn spring-boot:run"
echo.
echo Opening Frontend in new window...
start "Frontend Server" cmd /k "cd frontend && npm run dev"
echo.

echo ========================================
echo Application Starting!
echo ========================================
echo.
echo Backend will be available at: http://localhost:8080
echo Frontend will be available at: http://localhost:5173
echo.
echo Press any key to view Docker logs...
pause >nul
docker-compose logs -f
