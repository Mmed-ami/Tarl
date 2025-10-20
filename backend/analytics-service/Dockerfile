# Build stage
ARG BASE_REGISTRY=public.ecr.aws/docker/library
FROM ${BASE_REGISTRY}/maven:3.8.5-eclipse-temurin-17 AS build

WORKDIR /app

# Copy pom.xml first to leverage Docker cache
COPY pom.xml .

# Copy source code
COPY src ./src

# Build the application (dependencies will be downloaded during build)
RUN mvn clean package -DskipTests -B

# Production stage
ARG BASE_REGISTRY=public.ecr.aws/docker/library
FROM ${BASE_REGISTRY}/eclipse-temurin:17-jre

WORKDIR /app

# Copy the jar file from build stage
COPY --from=build /app/target/analytics-service-0.0.1-SNAPSHOT.jar app.jar

# Expose port 8085
EXPOSE 8085

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
