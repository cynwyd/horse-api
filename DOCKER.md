# horse-api Docker Instructions

FastAPI service (Python 3, Uvicorn) listening on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-c4wy4 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-c4wy4
```

Test it:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- The app runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000` so the service is reachable from outside the container.
- `/app/VERSION` contains the UTC timestamp of the image build. Read it with:
  `docker run --rm horse-api-c4wy4 cat /app/VERSION`
- Service name: `api-c4wy4`

## Environment variables

None required.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
