#!/bin/bash

# Test script to verify backend functionality

echo "Testing backend connectivity..."

# Test health endpoint
echo "Testing health endpoint..."
curl -X GET http://localhost:8080/api/health

echo ""
echo "Testing registration endpoint..."
# Test registration endpoint
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "Test1234!",
    "firstName": "Test",
    "lastName": "User",
    "role": "STUDENT"
  }'

echo ""
echo "Testing login endpoint..."
# Test login endpoint
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "Test1234!"
  }'

echo ""