# Day 03 Docker Build and Compose

This directory materializes the Day 3 course labs around volumes, Dockerfiles, and Docker Compose.

## Labs

- `01-volume-mysql`: named-volume workflow with MySQL and an example SQL backup
- `02-flask-dockerfile-basic`: a cache-friendly Flask Dockerfile
- `03-node-api-production`: a production-oriented Node.js Dockerfile
- `04-compose-web-stack`: a multi-service Compose example with override and prod variants

## Suggested flow

1. Start with the volume lab to understand persistent data.
2. Move to the Flask Dockerfile and inspect cache-friendly `COPY` ordering.
3. Compare the Flask Dockerfile with the Node production Dockerfile.
4. Finish with the Compose stack and validate the merged config output.

## Safety

- Example secrets stay in `.env.example` only.
- Copy `.env.example` to `.env` locally before running the Compose examples.
- Do not commit a real `.env` file back into this repository.
