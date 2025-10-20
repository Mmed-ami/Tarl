# Build stage
ARG BASE_REGISTRY=public.ecr.aws/docker/library
FROM ${BASE_REGISTRY}/maven:3.8.5-eclipse-temurin-17 AS build

# Définir le répertoire de travail
WORKDIR /app

# Copier le fichier pom.xml first to leverage Docker cache
COPY pom.xml .

# Copier le code source
COPY src ./src

# Construire l'application (dependencies will be downloaded during build)
RUN mvn clean package -DskipTests -B

# Production stage
ARG BASE_REGISTRY=public.ecr.aws/docker/library
FROM ${BASE_REGISTRY}/eclipse-temurin:17-jre

# Définir le répertoire de travail
WORKDIR /app

# Copier le fichier jar depuis l'étape de construction
COPY --from=build /app/target/gateway-service-0.0.1-SNAPSHOT.jar app.jar

# Exposer le port 8080
EXPOSE 8080

# Exécuter l'application
ENTRYPOINT ["java", "-jar", "app.jar"]