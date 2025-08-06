from openjdk:17-jdk-slim
workdir /app
copy mvnw .
copy .mvn .mvn
copy pom.xml .
run chmod +x ./mvnw
run ./mvnw dependency:go-offline -B
copy src src
run ./mvnw clean package -DskipTests
expose 8080
entrypoint ["java", "-jar", "target/quicktax-0.0.1-SNAPSHOT.jar"]