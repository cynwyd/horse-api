# Running horse-api-ph8fw with Docker

FastAPI application served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-ph8fw .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-ph8fw
```

Test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3)
- Runs as non-root user `appuser`
- Listens on `0.0.0.0:8000`
- Health check endpoint: `GET /` (HTTP 200)
- A `VERSION` file with the image build timestamp (UTC) is in `/app/VERSION`
- Service name: `horse-api-ph8fw`

## Environment variables

None required.

## Secrets

The application uses no secrets. If you add any, don't bake them into the image. Use [Amazon ECS secrets from AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS security practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) (Secrets Manager or KMS encryption).
