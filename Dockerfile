## build stage
#FROM gradle:8.7-jdk21 AS build
#WORKDIR /home/gradle/src
#COPY . .
#RUN gradle clean build --no-daemon

# run stage
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY ./build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","app.jar"]
