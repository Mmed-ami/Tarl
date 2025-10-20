@echo off
REM Simple script to test PostgreSQL database connection via Docker
REM Make sure Docker containers are running

echo Testing PostgreSQL database connection via Docker...

REM Test database connection using Docker
docker exec tarl_postgres psql -U postgres -d tarl_users -c "SELECT version();" >nul 2>&1

if %ERRORLEVEL% EQU 0 (
    echo SUCCESS: Connected to PostgreSQL database 'tarl_users' via Docker
    echo Database connection is working correctly.
) else (
    echo ERROR: Could not connect to PostgreSQL database 'tarl_users'
    echo Please check:
    echo 1. Docker containers are running (docker ps)
    echo 2. Container 'tarl_postgres' exists
    echo 3. Database 'tarl_users' exists
    echo 4. PostgreSQL is accessible on port 5433 (mapped from 5432 internal)
)