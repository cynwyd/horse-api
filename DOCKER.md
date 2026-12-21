# Docker Instructions for horse-api-4sh9q

FastAPI application served by Uvicorn on port 8000, running as a non-root user (`appuser`).

## Build

The build context must be the root of the extracted source directory (where `Dockerfile` is located).

```
# From the root of the extracted source archive:
docker build -t horse-api-4sh9q .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-4sh9q
```

Test:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION file

The image contains `/app/VERSION` with the UTC build timestamp:

```
docker run --rm horse-api-4sh9q cat /app/VERSION
```

## Environment variables

None required. The application does not read any environment variables.

## Secrets

No secrets are used. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.

## Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI API, health check at `/` |
