# syntax=docker/dockerfile:1

# Build stage
FROM maven:3.9-eclipse-temurin-21 AS builder
WORKDIR /app

COPY pom.xml .
COPY src ./src
COPY oracle ./oracle

RUN mvn -B -DskipTests clean package

# Runtime stage
FROM eclipse-temurin:21-jre
WORKDIR /app

COPY --from=builder /app/target/*.jar /app/app.jar
COPY --from=builder /app/oracle /oracle

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
