# Node API Production Dockerfile

Use this sample for the Day 3 production-oriented Dockerfile exercise.

## Suggested commands

```bash
docker build -t hello-api:prod .
docker run -d -p 3000:3000 --name hello-api hello-api:prod
curl http://localhost:3000/
curl http://localhost:3000/health
docker exec hello-api whoami
docker rm -f hello-api
```

## Practice goals

- Confirm the runtime container does not run as root
- Compare the multi-stage structure with the Flask example
- Review `.dockerignore` and cache boundaries around `package*.json`
