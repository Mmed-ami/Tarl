# Troubleshooting "Failed to fetch" Error

This guide will help you diagnose and fix the "Failed to fetch" error when trying to register or login.

## 1. Check if the Backend Service is Running

Make sure the Spring Boot backend service is running:

```bash
# Navigate to the backend directory
cd backend

# Start the Spring Boot application
mvn spring-boot:run
```

You should see output similar to:
```
INFO 12345 --- [           main] o.s.b.w.embedded.tomcat.TomcatWebServer  : Tomcat started on port(s): 8080 (http)
INFO 12345 --- [           main] com.tarl.authservice.AuthServiceApplication : Started AuthServiceApplication in 3.456 seconds
```

## 2. Verify Database Connection

Make sure PostgreSQL is running and accessible:

1. Check if PostgreSQL is running:
   ```bash
   # On Windows
   net start | findstr postgresql
   
   # On Linux/Mac
   systemctl status postgresql
   ```

2. Test database connection:
   ```bash
   psql -h localhost -p 5432 -U postgres tarl_users
   ```

3. If the database doesn't exist, create it:
   ```sql
   CREATE DATABASE tarl_users;
   ```

4. Run the database schema:

## Database Connection Testing

To test the database connection directly, you can use the provided test scripts:

### On Windows:
```bash
test-db-connection.bat
```

### On Linux/Mac:
```bash
chmod +x test-db-connection.sh
./test-db-connection.sh
```

These scripts will verify that:
- PostgreSQL service is running
- Database `tarl_users` exists
- Username `postgres` and password are correct

If the database connection test fails, check:
1. PostgreSQL service is running
2. Database `tarl_users` exists and has been initialized with the schema
3. Username and password in `application.properties` are correct
   ```bash
   psql -h localhost -p 5432 -U postgres tarl_users < ../database/user-service-schema.sql
   ```

## 3. Test Backend Endpoints

Use the provided test scripts:

### On Windows:
```bash
test-backend.bat
```

### On Linux/Mac:
```bash
chmod +x test-backend.sh
./test-backend.sh
```

You should see responses like:
```json
{"status":"OK","message":"TARL Auth Service is running"}
```

## 4. Check Network Connectivity

Verify that the frontend can reach the backend:

```bash
# Test from command line
curl http://localhost:8080/api/health
```

## 5. Check CORS Configuration

The backend should have CORS configured to allow requests from the frontend. Check `SecurityConfig.java`:

```java
@Bean
public CorsConfigurationSource corsConfigurationSource() {
    CorsConfiguration configuration = new CorsConfiguration();
    configuration.setAllowedOriginPatterns(Arrays.asList("*"));
    configuration.setAllowedMethods(Arrays.asList("GET", "POST", "PUT", "DELETE", "OPTIONS"));
    configuration.setAllowedHeaders(Arrays.asList("*"));
    configuration.setAllowCredentials(true);
    
    UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
    source.registerCorsConfiguration("/**", configuration);
    return source;
}
```

## 6. Check Frontend Configuration

Verify that the frontend is configured to use the correct backend URL:

In `frontend/.env`:
```
VITE_API_URL=http://localhost:8080/api
```

## 7. Common Issues and Solutions

### Issue: "Connection refused" error
**Solution:** Make sure the backend service is running on port 8080.

### Issue: Database connection failed
**Solution:** 
1. Verify PostgreSQL is running
2. Check database credentials in `application.properties`
3. Ensure the `tarl_users` database exists

### Issue: CORS error in browser console
**Solution:** 
1. Check that `@CrossOrigin(origins = "*")` is present on controllers
2. Verify CORS configuration in `SecurityConfig.java`

### Issue: "Failed to fetch" with no additional details
**Solution:**
1. Check browser developer tools Network tab for more details
2. Verify the backend service is running
3. Check firewall settings
4. Ensure ports 8080 (backend) and 5173 (frontend) are not blocked

## 8. Debugging Steps

1. Check backend logs for errors:
   ```
   2023-01-01 12:00:00.000 DEBUG 12345 --- [nio-8080-exec-1] com.tarl.authservice.AuthService  : Registration request received
   ```

2. Check browser console for JavaScript errors:
   ```
   POST http://localhost:8080/api/auth/register net::ERR_CONNECTION_REFUSED
   ```

3. Use browser developer tools Network tab to see the actual request and response

## 9. Testing with Postman or curl

You can test the endpoints directly:

### Registration:
```bash
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "Test1234!",
    "firstName": "Test",
    "lastName": "User",
    "role": "STUDENT"
  }'
```

### Login:
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "Test1234!"
  }'
```

## 10. Additional Debugging

If you're still having issues:

1. Enable more detailed logging by adding to `application.properties`:
   ```properties
   logging.level.org.springframework.web=DEBUG
   logging.level.org.springframework.security=DEBUG
   logging.level.org.hibernate=DEBUG
   ```

2. Check the database directly:
   ```sql
   SELECT * FROM users LIMIT 5;
   ```

3. Verify JWT secret keys in `application.properties` are properly configured.

If you continue to experience issues, please provide:
1. The exact error message from the browser console
2. Backend logs when the error occurs
3. Output from the test scripts