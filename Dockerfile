# ---------- Build stage ----------
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace

# Copy Maven config and sources
COPY pom.xml .
COPY src ./src

# Build the application (skip tests for faster builds)
RUN mvn -B -DskipTests clean package

# ---------- Runtime stage ----------
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Optional: run as non-root user
RUN addgroup -S app && adduser -S app -G app

# Copy the built jar from the build stage

# Copy the built jar from the build stage
COPY --from=build /workspace/target/*.jar /app/app.jar

# Copy .env file to the runtime image
COPY .env /app/.env

# Expose Spring Boot default port
EXPOSE 8081

# Allow optional JVM flags via JAVA_OPTS
ENV JAVA_OPTS=""

# Start the backend
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar /app/app.jar"]