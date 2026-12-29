# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`, `main.py`, and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-5wehu .
```

The build writes the build timestamp (UTC, ISO 8601) to `/app/VERSION` inside the image.

## Run

```
docker run --rm -p 8000:8000 horse-api-5wehu
```

The application listens on `0.0.0.0:8000`.

## Verify

```
curl http://localhost:8000/
# {"status":"healthy","message":"Hello from inside the container!"}

docker run --rm horse-api-5wehu cat /app/VERSION
```

## Environment variables

The application does not read any environment variables.

## Secrets

The application does not need any secrets. If you add some later, use AWS Secrets Manager with [ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS secrets handling](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake them into the image.

## Health check

`GET /` returns HTTP 200.
