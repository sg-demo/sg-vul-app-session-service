# syntax=docker/dockerfile:1
# Service: session-service
# Owner: team-identity
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/session-service
ARG APP_VERSION=1.5.0
FROM eclipse-temurin:17.0.21.1_2-jdk-jammy
LABEL org.opencontainers.image.title="session-service-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
