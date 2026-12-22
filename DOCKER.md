# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000. The image runs as a non-root `appuser` and includes a `/app/VERSION` file containing the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

Check the build timestamp:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

If secrets are added later, inject them at deploy time with [Amazon ECS secrets from AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS security best practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake them into the image.

## Ports

| Port | Protocol | Description | Health check |
|------|----------|-------------|--------------|
| 8000 | HTTP | FastAPI API | `GET /` returns 200 |
