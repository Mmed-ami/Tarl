# Build stage
ARG BASE_REGISTRY=public.ecr.aws/docker/library
FROM ${BASE_REGISTRY}/maven:3.8.5-openjdk-17 AS build

WORKDIR /app

# Copy pom.xml first to leverage Docker cache
COPY pom.xml .

# Copy source code
COPY src ./src

# Build the application with resilient settings for flaky networks
# -B batch mode; -e show errors; -V show versions; -DskipTests skip tests
# -Dmaven.wagon.httpconnectionManager.maxTotal=50 and defaultMaxPerRoute to improve concurrency
# -Dmaven.resolver.transport=wagon, -Dorg.slf4j.simpleLogger... to reduce noise
# --no-transfer-progress to avoid slow consoles; -DretryFailedDeploymentCount=3 to retry
RUN mvn -B -e -V --no-transfer-progress clean package -DskipTests \
    -DretryFailedDeploymentCount=3 \
    -Dmaven.wagon.httpconnectionManager.maxTotal=50 \
    -Dmaven.wagon.httpconnectionManager.defaultMaxPerRoute=20

# Production stage
ARG BASE_REGISTRY=public.ecr.aws/docker/library
FROM ${BASE_REGISTRY}/openjdk:17-jdk-slim

WORKDIR /app

# Install curl for healthcheck
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

# Copy the jar file from build stage
COPY --from=build /app/target/assessment-service-0.0.1-SNAPSHOT.jar app.jar

# Expose port 8082
EXPOSE 8082

# Healthcheck - verify that the service is responding
HEALTHCHECK --interval=30s --timeout=3s --start-period=40s --retries=3 \
  CMD curl -f http://localhost:8082/actuator/health || exit 1

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]