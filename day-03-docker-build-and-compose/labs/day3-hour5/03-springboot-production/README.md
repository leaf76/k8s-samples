# Spring Boot production sample

Sample hour: `day3-hour5`
Course hour: `Hour 12`

Course schedule alignment: `Spring Boot Dockerfile`

## Execution intent

Build a Spring Boot service with a production-oriented Dockerfile that keeps Maven out of the final image, runs as a non-root user, and exposes an actuator health endpoint.

## Validation commands

```bash
docker build -t day3-springboot-prod .
docker run -d --name day3-springboot-prod -p 8080:8080 day3-springboot-prod
curl http://localhost:8080
curl http://localhost:8080/actuator/health
docker run --rm --entrypoint id day3-springboot-prod
docker rm -f day3-springboot-prod
```

## Troubleshooting notes

- If dependency download is slow, rebuild once to confirm the Maven dependency layer is cached.
- If the health check stays `starting`, inspect `docker logs day3-springboot-prod` and wait for the application bootstrap to finish.
- If the service exits immediately, verify the jar was copied into `/app/app.jar` during the runtime stage.

## Expected outcomes

- The final image does not contain Maven.
- The container serves traffic on port `8080`.
- The actuator health endpoint returns `UP`.
- The runtime container uses the non-root `appuser`.

## Differences from source

- This is a schedule-aligned supplement from `course-schedule.md`, not a direct block mapping from `day3-hour12.md`.
- The sample adds actuator health checks to make runtime validation explicit.
- The runtime stage uses `eclipse-temurin:17-jre-jammy` so the sample remains runnable on arm64 hosts where the lesson's Alpine JRE tags are unavailable.

## Key files

- `Dockerfile`
- `.dockerignore`
- `pom.xml`
- `src/main/resources/application.properties`
