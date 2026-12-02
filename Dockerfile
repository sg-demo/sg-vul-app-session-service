# Service: session-service
# Owner: team-identity
FROM eclipse-temurin:17.0.21.1_2-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.21.1_2-jre-jammy
WORKDIR /opt/app
COPY --from=build /src/target/session-service.jar /opt/app/session-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/session-service.jar"]
