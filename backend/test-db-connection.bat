@echo off
REM Simple script to test PostgreSQL database connection
REM Make sure PostgreSQL is running and accessible

echo Testing PostgreSQL database connection...

REM Test database connection
psql -h localhost -p 5432 -U postgres tarl_users -c "SELECT version();" >nul 2>&1

if %ERRORLEVEL% EQU 0 (
    echo SUCCESS: Connected to PostgreSQL database 'tarl_users'
    echo Database connection is working correctly.
) else (
    echo ERROR: Could not connect to PostgreSQL database 'tarl_users'
    echo Please check:
    echo 1. PostgreSQL service is running
    echo 2. Database 'tarl_users' exists
    echo 3. Username 'postgres' and password are correct
    echo 4. PostgreSQL is listening on port 5432
)