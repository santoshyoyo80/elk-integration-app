FROM eclipse-temurin:17-jdk

# Set working directory
WORKDIR /app

# Copy built JAR file
COPY build/libs/elk-integration-app-0.0.1-SNAPSHOT.jar app.jar
# Expose application port
EXPOSE 8080

# Run the application
ENTRYPOINT ["java","-jar","/app/app.jar"]