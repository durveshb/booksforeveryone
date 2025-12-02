# ----------------------------------------------------------------------------------
# STAGE 1: Build the Application
# This stage compiles the Java code and creates the executable JAR file.
# ----------------------------------------------------------------------------------
FROM eclipse-temurin:17-jdk-focal AS builder

# Set the working directory inside the container
WORKDIR /app

# Copy the Maven project files (pom.xml) first to cache dependencies
COPY pom.xml .

# Copy the Maven Wrapper files (mvnw and .mvn directory)
# You need the wrapper itself AND its associated files
COPY mvnw .
COPY .mvn .mvn

# Make the wrapper script executable
RUN chmod +x mvnw

# Copy the source code
COPY src ./src

# Build the application
# The `package` goal creates the JAR file in the target directory
RUN ./mvnw package -DskipTests

# ----------------------------------------------------------------------------------
# STAGE 2: Create the Final, Lean Runtime Image
# This stage only copies the final JAR and the JRE, dramatically reducing size.
# ----------------------------------------------------------------------------------
FROM eclipse-temurin:17-jre-focal

# Set the working directory
WORKDIR /app

# Copy the built JAR file from the 'builder' stage
# The name 'demo-0.0.1-SNAPSHOT.jar' depends on your project's artifactId and version
# Check your target folder for the exact name!
COPY --from=builder /app/target/*.jar app.jar

# Define the port the container will expose (Spring Boot defaults to 8080)
EXPOSE 8080

# Command to run the application when the container starts
ENTRYPOINT ["java", "-jar", "app.jar"]