# Service: session-service
# Owner: team-identity
FROM eclipse-temurin:17.0.8_7-jdk-focal AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.8_7-jre-focal
WORKDIR /opt/app
COPY --from=build /src/target/session-service.jar /opt/app/session-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/session-service.jar"]
