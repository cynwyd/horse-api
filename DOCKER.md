# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000, running as a non-root user (`appuser`) on Amazon Linux 2023.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py`, and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the endpoint:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION file

A `VERSION` file containing the UTC build timestamp (ISO 8601) is written to `/app/VERSION` at image build time:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application does not read any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.

## Health check

`GET /` returns HTTP 200.
