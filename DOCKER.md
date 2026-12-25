# Docker Instructions

FastAPI service (`api-zaf98`) served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t api-zaf98 .
```

## Run

```
docker run --rm -p 8000:8000 api-zaf98
```

Test: `curl http://localhost:8000/`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3).
- Runs as non-root user `appuser`.
- Listens on `0.0.0.0:8000`.
- A `/app/VERSION` file containing the UTC build timestamp is included in the image: `docker run --rm api-zaf98 cat /app/VERSION`.
- Health check endpoint: `GET /` returns 200.

## Environment variables

None required.

## Secrets

The application has no secrets. For secrets in future, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
