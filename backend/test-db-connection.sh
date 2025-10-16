#!/bin/bash

# Simple script to test PostgreSQL database connection
# Make sure PostgreSQL is running and accessible

echo "Testing PostgreSQL database connection..."

# Test database connection
psql -h localhost -p 5432 -U postgres tarl_users -c "SELECT version();" >/dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "SUCCESS: Connected to PostgreSQL database 'tarl_users'"
    echo "Database connection is working correctly."
else
    echo "ERROR: Could not connect to PostgreSQL database 'tarl_users'"
    echo "Please check:"
    echo "1. PostgreSQL service is running"
    echo "2. Database 'tarl_users' exists"
    echo "3. Username 'postgres' and password are correct"
    echo "4. PostgreSQL is listening on port 5432"
fi