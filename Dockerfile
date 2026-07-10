FROM maven:3.9.8-eclipse-temurin-17 AS build
WORKDIR /workspace
COPY pom.xml ./
COPY src ./src
RUN mvn -B -DskipTests package

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /workspace/target/*.jar app.jar
ENV CONFIG_SERVER_HOST=localhost
ENV EUREKA_HOST=localhost
ENV SPRING_CONFIG_IMPORT=optional:configserver:http://${CONFIG_SERVER_HOST}:8888
ENV EUREKA_CLIENT_SERVICEURL_DEFAULTZONE=http://${EUREKA_HOST}:8761/eureka
EXPOSE 8088
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
