# --- Stage 1: Build the Application ---
# We use a Docker image that has Maven and JDK 17 pre-installed
FROM maven:3.8.5-openjdk-17 AS build

# Set the working directory inside the container
WORKDIR /app

# Copy only the POM file first (for better caching of dependencies)
COPY pom.xml .

# Download dependencies (this layer will be cached if pom.xml doesn't change)
RUN mvn dependency:go-offline

# Copy the actual source code
COPY src ./src

# Build the application (skip tests to speed up the container build)
RUN mvn clean package -DskipTests

# --- Stage 2: The Runtime Environment ---
# Now we switch to a tiny, "distroless" or slim JRE image
FROM eclipse-temurin:17-jre-alpine

# Set the working directory
WORKDIR /app

# Copy ONLY the JAR file from the 'build' stage above
# Notice the --from=build flag
COPY --from=build /app/target/*.jar app.jar

# Expose port 8080 (standard Spring Boot port)
EXPOSE 8080

# The command to run the application
ENTRYPOINT ["java", "-jar", "app.jar"]