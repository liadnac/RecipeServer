FROM amazoncorretto:25.0.5-alpine AS recipe-build
WORKDIR /src
COPY gradlew build.gradle.kts settings.gradle.kts gradle.properties ./
COPY gradle ./gradle
COPY src ./src
RUN ./gradlew --no-daemon buildFatJar && cp build/libs/fat.jar /fat.jar

FROM amazoncorretto:25.0.5-alpine AS runtime
WORKDIR /
# CI overrides recipe-build with the native runner's already-tested JAR.
COPY --from=recipe-build /fat.jar /app/fat.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/fat.jar"]
