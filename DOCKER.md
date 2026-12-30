# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION file

The image contains `/app/VERSION`, which holds the UTC timestamp of the image build (ISO 8601 format).

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

None required.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with Amazon ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or Amazon EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of embedding them in the image.

## Ports

| Port | Protocol | Description | Health check |
|------|----------|-------------|--------------|
| 8000 | HTTP | FastAPI API | `GET /` returns 200 |
