# Docker Instructions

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

The API is then available at http://localhost:8000/ and returns a JSON health message.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3, FastAPI, Uvicorn)
- The app runs as the non-root user `appuser` and listens on `0.0.0.0:8000`.
- A `VERSION` file containing the UTC build timestamp is included at `/app/VERSION`.
  View it with: `docker run --rm horse-api cat /app/VERSION`
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
rather than baking them into the image.
