# Docker instructions for horse-api

FastAPI service served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-9loru .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-9loru
```

Test the service:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The application runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`, so it is reachable from outside the container.
- A `VERSION` file containing the UTC build timestamp is at `/app/VERSION`. Read it with `docker run --rm horse-api-9loru cat /app/VERSION`.
- The service name suffix is `-9loru`, so the image name is `horse-api-9loru`.
- This repository has no `index.js`, so the requested hostname change did not apply. The `0.0.0.0` binding is set in the Dockerfile `CMD`.

## Environment variables

The application needs none.

## Secrets

The application has no secrets. If secrets are added later, inject them at runtime:

- ECS: [AWS Secrets Manager secrets as environment variables](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- EKS: [Kubernetes security with Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
