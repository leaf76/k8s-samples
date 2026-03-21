# Node TypeScript production sample

Sample hour: `day3-hour5`
Course hour: `Hour 12`

Course schedule alignment: `Node.js + TypeScript production Dockerfile`

## Execution intent

Build a TypeScript API with a builder stage, copy only compiled output and production dependencies into the runtime stage, and keep the container non-root.

## Validation commands

```bash
docker build -t day3-node-ts .
docker run -d --name day3-node-ts -p 3000:3000 day3-node-ts
curl http://localhost:3000
curl http://localhost:3000/health
docker run --rm --entrypoint id day3-node-ts
docker rm -f day3-node-ts
```

## Expected outcomes

- TypeScript compiles to `dist/` in the builder stage.
- The final image contains runtime dependencies only.
- The container runs as the built-in `node` user and reports healthy.

## Differences from source

- This is a schedule-aligned supplement from `course-schedule.md`, not a direct block mapping from `day3-hour12.md`.
- The sample focuses on a compact API so the Dockerfile remains easy to inspect.

## Key files

- `Dockerfile`
- `.dockerignore`
- `package.json`
- `tsconfig.json`
- `src/server.ts`
