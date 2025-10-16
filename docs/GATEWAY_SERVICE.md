# Gateway Service Documentation

## Overview

The Gateway Service acts as the central entry point for all client requests to the backend services. It provides API routing, load balancing, security filtering, and request/response transformation.

## Technologies

- Spring Cloud Gateway
- Netflix Eureka Client
- Spring Boot Actuator

## Configuration

The Gateway Service is configured through the `application.yml` file:

```yaml
server:
  port: 8080

spring:
  application:
    name: gateway-service
  cloud:
    gateway:
      routes:
        - id: user-service
          uri: lb://user-service
          predicates:
            - Path=/api/users/**
        - id: assessment-service
          uri: lb://assessment-service
          predicates:
            - Path=/api/assessments/**
        - id: content-service
          uri: lb://content-service
          predicates:
            - Path=/api/content/**
        - id: ai-service
          uri: lb://ai-service
          predicates:
            - Path=/api/learning-paths/**
        - id: analytics-service
          uri: lb://analytics-service
          predicates:
            - Path=/api/analytics/**

eureka:
  client:
    service-url:
      defaultZone: http://localhost:8761/eureka/
  instance:
    prefer-ip-address: true

management:
  endpoints:
    web:
      exposure:
        include: health,info,gateway
  endpoint:
    gateway:
      enabled: true
```

## API Routes

The Gateway Service routes requests to the appropriate backend services based on the URL path:

1. **User Service**: `/api/users/**` → `lb://user-service`
2. **Assessment Service**: `/api/assessments/**` → `lb://assessment-service`
3. **Content Service**: `/api/content/**` → `lb://content-service`
4. **AI Service**: `/api/learning-paths/**` → `lb://ai-service`
5. **Analytics Service**: `/api/analytics/**` → `lb://analytics-service`

## Load Balancing

The Gateway Service uses client-side load balancing through Netflix Eureka. It automatically discovers available service instances and distributes requests among them.

## Security

The Gateway Service acts as the first line of defense, handling:
- JWT token validation
- Rate limiting
- Request filtering
- SSL termination

## Monitoring

The Gateway Service exposes several actuator endpoints for monitoring:
- `/actuator/health`: Health status
- `/actuator/info`: Application information
- `/actuator/gateway`: Gateway-specific information

## Deployment

The Gateway Service can be deployed using Docker with the following Dockerfile:

```dockerfile
# Multi-stage build
# Stage 1: Build the application
FROM maven:3.8.4-openjdk-17 AS build

# Set the working directory
WORKDIR /app

# Copy the pom.xml file
COPY pom.xml .

# Download dependencies
RUN mvn dependency:go-offline -B

# Copy the source code
COPY src ./src

# Build the application
RUN mvn clean package -DskipTests

# Stage 2: Runtime
FROM openjdk:17-jdk-slim

# Set the working directory
WORKDIR /app

# Copy the jar file from the build stage
COPY --from=build /app/target/*.jar app.jar

# Expose the port
EXPOSE 8080

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
```

## Troubleshooting

### Common Issues

1. **Service Not Found**: Ensure all services are registered with Eureka
2. **Routing Issues**: Check route configuration in application.yml
3. **Performance Problems**: Monitor load balancer and service instances

### Logs

The Gateway Service logs important information including:
- Request routing
- Response codes
- Error messages
- Load balancing decisions