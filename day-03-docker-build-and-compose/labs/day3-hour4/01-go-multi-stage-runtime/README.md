# Go multi-stage runtime sample

Sample hour: `day3-hour4`
Course hour: `Hour 11`

Source blocks: D3H11-B01, D3H11-B02, D3H11-B04, D3H11-B05, D3H11-B06, D3H11-B07, D3H11-B08, D3H11-B10

## Execution intent

Build a small Go HTTP service that demonstrates `.dockerignore`, cache-friendly ordering, merged `RUN` instructions, non-root runtime, and a Go-focused multi-stage build.

## Validation commands

```bash
docker build -t day3-go-runtime .
docker run -d --name day3-go-runtime -p 8080:8080 day3-go-runtime
curl http://localhost:8080
docker run --rm day3-go-runtime id
docker rm -f day3-go-runtime
```

## Expected outcomes

- The image builds with a two-stage Dockerfile.
- The service responds on `http://localhost:8080`.
- `docker run --rm day3-go-runtime id` shows a non-root user.

## Differences from source

- This sample keeps the lesson focused on the Go multi-stage path instead of duplicating the existing Node production sample in `day3-hour5`.
- Registry publishing and offline export remain reference-only topics in the lesson notes.

## Key files

- `Dockerfile`
- `.dockerignore`
- `go.mod`
- `main.go`
