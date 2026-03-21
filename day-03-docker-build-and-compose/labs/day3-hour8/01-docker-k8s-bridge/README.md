# Docker to Kubernetes bridge demo

Sample hour: `day3-hour8`
Course hour: `Hour 15`

Source blocks: D3H15-B02, D3H15-B03, D3H15-B04, D3H15-B05, D3H15-B07, D3H15-B08, D3H15-B12, D3H15-B13, D3H15-B14, D3H15-B16, D3H15-B17, D3H15-B18, D3H15-B20, D3H15-B21

## Execution intent

Use plain Docker commands to simulate the mechanics that Kubernetes automates: image builds, multiple replicas, one shared entry point, rolling replacement, and the lack of self-healing.

## 1. Build preview

```bash
docker build --build-arg APP_VERSION=v1 -t demo-web:v1 .
docker run -d --name demo-preview -p 18080:8000 demo-web:v1
curl http://localhost:18080
docker rm -f demo-preview
```

Docker concept: one image template becomes one running container instance.
Kubernetes concept: a Pod still starts from an image, but the controller manages the lifecycle.

## 2. Create `demo-net` and three replicas

```bash
docker network create demo-net

docker run -d --name web1 --hostname web1 --network demo-net demo-web:v1
docker run -d --name web2 --hostname web2 --network demo-net demo-web:v1
docker run -d --name web3 --hostname web3 --network demo-net demo-web:v1

docker ps
```

Docker concept: three independent containers based on the same image.
Kubernetes concept: `replicas: 3` managed by a Deployment or ReplicaSet.

## 3. Add Nginx as the shared entry point

```bash
docker run -d \
  --name nginx \
  --network demo-net \
  -p 8080:80 \
  -v "$PWD/nginx.conf:/etc/nginx/nginx.conf:ro" \
  nginx:1.27-alpine

for i in 1 2 3 4 5 6; do
  curl -s http://localhost:8080
  echo
done
```

Docker concept: Nginx resolves `web1`, `web2`, and `web3` by container name on the shared bridge network.
Kubernetes concept: a Service gives one stable entry point in front of multiple Pods.

## 4. Simulate a rolling update

```bash
docker build --build-arg APP_VERSION=v2 -t demo-web:v2 .

docker rm -f web1
docker run -d --name web1 --hostname web1 --network demo-net demo-web:v2

docker rm -f web2
docker run -d --name web2 --hostname web2 --network demo-net demo-web:v2

docker rm -f web3
docker run -d --name web3 --hostname web3 --network demo-net demo-web:v2

for i in 1 2 3 4 5 6; do
  curl -s http://localhost:8080
  echo
done
```

Docker concept: you manually replace old containers with new ones.
Kubernetes concept: a Deployment coordinates rollout order, surge, and availability.

## 5. Show the self-healing gap

```bash
docker stop web2
curl -s http://localhost:8080
docker rm web2
docker run -d --name web2 --hostname web2 --network demo-net demo-web:v2
```

Docker concept: nothing recreates the missing replica for you.
Kubernetes concept: the controller notices drift and brings the replica count back.

## Cleanup

```bash
docker rm -f nginx web1 web2 web3
docker network rm demo-net
```

## Differences from source

- Version changes come from `--build-arg APP_VERSION=...` instead of editing `app.py`, so the repo stays clean between runs.
- The demo stays on plain Docker commands on purpose; no Compose file is added here.

## Key files

- `app.py`
- `requirements.txt`
- `Dockerfile`
- `.dockerignore`
- `nginx.conf`
