@echo off
echo ==============================================
echo Installing dependencies and starting CampusConnect...
echo ==============================================

echo Creating .env files for backend services...

set "ROOTD=%CD%"

cd %ROOTD%\backend\auth-service
if not exist .env (
    echo MONGODB_URI=mongodb://localhost:27017/CampusConnect_auth> .env
    echo JWT_SECRET=your_jwt_secret_key>> .env
    echo PORT=8001>> .env
)

cd %ROOTD%\backend\event-service
if not exist .env (
    echo MONGODB_URI=mongodb://localhost:27017/CampusConnect_events> .env
    echo PORT=8002>> .env
)

cd %ROOTD%\backend\notification-service
if not exist .env (
    echo MONGODB_URI=mongodb://localhost:27017/CampusConnect_notifications> .env
    echo PORT=8003>> .env
)

cd %ROOTD%\backend\leaderboard-service
if not exist .env (
    echo MONGODB_URI=mongodb://localhost:27017/CampusConnect_leaderboard> .env
    echo PORT=8004>> .env
)

cd %ROOTD%\backend\settings-service
if not exist .env (
    echo MONGODB_URI=mongodb://localhost:27017/CampusConnect_settings> .env
    echo PORT=8005>> .env
)

cd %ROOTD%\backend\gateway
if not exist .env (
    echo PORT=8000> .env
    echo AUTH_SERVICE=http://localhost:8001>> .env
    echo EVENT_SERVICE=http://localhost:8002>> .env
    echo NOTIFICATION_SERVICE=http://localhost:8003>> .env
    echo LEADERBOARD_SERVICE=http://localhost:8004>> .env
    echo SETTINGS_SERVICE=http://localhost:8005>> .env
)

cd %ROOTD%

echo.
echo Installing dependencies...
echo [Frontend]
cd %ROOTD%\frontend
call npm install
echo [Gateway]
cd %ROOTD%\backend\gateway
call npm install
echo [Auth Service]
cd %ROOTD%\backend\auth-service
call npm install
echo [Event Service]
cd %ROOTD%\backend\event-service
call npm install
echo [Notification Service]
cd %ROOTD%\backend\notification-service
call npm install
echo [Leaderboard Service]
cd %ROOTD%\backend\leaderboard-service
call npm install
echo [Settings Service]
cd %ROOTD%\backend\settings-service
call npm install

echo.
echo Starting all services...
start "Frontend" cmd /c "cd %ROOTD%\frontend && npm run dev"
start "API Gateway" cmd /c "cd %ROOTD%\backend\gateway && npm run dev"
start "Auth Service" cmd /c "cd %ROOTD%\backend\auth-service && npm run dev"
start "Event Service" cmd /c "cd %ROOTD%\backend\event-service && npm run dev"
start "Notification Service" cmd /c "cd %ROOTD%\backend\notification-service && npm run dev"
start "Leaderboard Service" cmd /c "cd %ROOTD%\backend\leaderboard-service && npm run dev"
start "Settings Service" cmd /c "cd %ROOTD%\backend\settings-service && npm run dev"

echo.
echo All services have been started in separate windows!
echo Frontend is available at http://localhost:5173
echo Gateway is available at http://localhost:8000
pause

