FROM maven:3.9.9-eclipse-temurin-21 AS builder
WORKDIR /app
COPY . .
RUN mvn clean install -DskipTests=true
# stage:2
FROM eclipse-temurin:21-jre
WORKDIR /app
RUN apt-get update && apt-get install -y curl
COPY --from=builder /app/target/*.jar  /app/expensesapp.jar
CMD ["java","-jar","/app/expensesapp.jar"]


