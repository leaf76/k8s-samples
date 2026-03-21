# Java Spring Boot multi-stage sample

Sample hour: `day3-hour4`
Course hour: `Hour 11`

Source blocks: D3H11-B11

## Execution intent

Build a minimal Spring Boot service with Maven in the builder stage and run the packaged jar on a JRE-only runtime image.

## Validation commands

```bash
docker build -t day3-java-multi-stage .
docker run -d --name day3-java-multi-stage -p 8080:8080 day3-java-multi-stage
curl http://localhost:8080
docker run --rm --entrypoint id day3-java-multi-stage
docker rm -f day3-java-multi-stage
```

## Expected outcomes

- The builder image contains Maven and JDK tooling, but the final runtime image does not.
- The service responds on `http://localhost:8080`.
- The runtime container uses the non-root `appuser`.

## Differences from source

- The sample keeps the application code intentionally small so the Dockerfile pattern stays obvious.
- The runtime stage stays in the Temurin JRE image family, but uses `eclipse-temurin:17-jre-jammy` because the Alpine JRE tags used in the lesson do not currently publish an arm64 manifest.
- The runtime stage applies explicit non-root ownership for the jar.

## Key files

- `Dockerfile`
- `.dockerignore`
- `pom.xml`
- `src/main/java/com/example/demo/DemoApplication.java`
