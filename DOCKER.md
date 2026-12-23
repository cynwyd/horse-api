# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing the `Dockerfile`).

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

## Details

- Base image: Amazon Linux 2023 with Python 3
- Server: Uvicorn, bound to `0.0.0.0:8000`
- Runs as the non-root user `appuser`
- A `VERSION` file containing the build timestamp (UTC) is at `/app/VERSION`:
  `docker run --rm horse-api cat /app/VERSION`
- Health check path: `/` (HTTP 200)

## Environment variables

The application does not read any environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
Do not bake secrets into the image.
