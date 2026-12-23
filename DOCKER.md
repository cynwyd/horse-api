# Running horse-api-qk20d with Docker

## Build

```
# From the root of the extracted source archive:
docker build -t horse-api-qk20d .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-qk20d
```

Then test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Service name: `horse-api-qk20d`
- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3, FastAPI, Uvicorn)
- Port: `8000` (HTTP). Health check path: `/`
- The server binds to `0.0.0.0` so it is reachable from outside the container. The repository has no `index.js`, so the bind address is set in the Uvicorn start command.
- The container runs as the non-root user `appuser`.
- `/app/VERSION` contains the UTC timestamp of the image build.
  To read it: `docker run --rm horse-api-qk20d cat /app/VERSION`

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If you add secrets later, use
[AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS security best practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of hardcoding them.
