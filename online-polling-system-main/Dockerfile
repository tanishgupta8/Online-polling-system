# =========================================================================
# Stage 1: Build the application using Maven and OpenJDK 17
# =========================================================================
FROM maven:3.8.5-openjdk-17-slim AS build
WORKDIR /app

# Copy only the pom.xml first to resolve and cache dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy the source code and build the production-ready package
COPY src ./src
RUN mvn clean package -DskipTests

# =========================================================================
# Stage 2: Create the lightweight production runtime image
# =========================================================================
FROM openjdk:17-jdk-slim
WORKDIR /app

# Copy the compiled JAR from the build stage
COPY --from=build /app/target/polling-app-0.0.1-SNAPSHOT.jar app.jar

# Expose the application port
EXPOSE 8080

# Set default production environment variables
ENV PORT=8080
ENV SPRING_PROFILES_ACTIVE=prod

# Run the JAR file with JVM optimizations tailored for container environments
ENTRYPOINT ["java", "-XX:+UseG1GC", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]
