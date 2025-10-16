@echo off
echo Testing backend connectivity...

echo Testing health endpoint...
curl -X GET http://localhost:8080/api/health

echo.
echo Testing registration endpoint...
curl -X POST http://localhost:8080/api/auth/register ^
  -H "Content-Type: application/json" ^
  -d "{\n    \"email\": \"test@example.com\",\n    \"password\": \"Test1234!\",\n    \"firstName\": \"Test\",\n    \"lastName\": \"User\",\n    \"role\": \"STUDENT\"\n  }"

echo.
echo Testing login endpoint...
curl -X POST http://localhost:8080/api/auth/login ^
  -H "Content-Type: application/json" ^
  -d "{\n    \"email\": \"test@example.com\",\n    \"password\": \"Test1234!\"\n  }"

echo.
pause