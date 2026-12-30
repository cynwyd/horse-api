# Docker instructions for horse-api

FastAPI application served by uvicorn on port 8000. The image is based on Amazon Linux 2023 and runs as a non-root user (`appuser`).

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

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION file

The image contains a `/app/VERSION` file with the UTC timestamp of the image build:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, avoid hardcoding them in the image. Use
[Amazon ECS secrets with AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS secrets handling](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).

## Health check

`GET /` returns HTTP 200 when the application is healthy.
