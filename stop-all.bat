@echo off
echo ========================================
echo Stopping CRUD Application
echo ========================================
echo.

echo Stopping Docker containers...
docker-compose down
echo.

echo ========================================
echo All services stopped!
echo ========================================
echo.
echo Note: Backend and Frontend terminal windows need to be closed manually.
echo Press Ctrl+C in each window to stop the servers.
echo.
pause
