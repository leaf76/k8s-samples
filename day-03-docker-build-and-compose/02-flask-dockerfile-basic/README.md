# Flask Dockerfile Basic

Use this sample for the Day 3 Flask Dockerfile lesson.

## Suggested commands

```bash
docker build -t flask-demo:v1 .
docker run -d -p 5000:5000 --name my-flask flask-demo:v1
curl http://localhost:5000/
curl http://localhost:5000/health
docker rm -f my-flask
```

## Practice goals

- Review why `requirements.txt` is copied before `app.py`
- Observe the healthcheck endpoint
- Change the version in `app.py` and rebuild to see cache reuse
