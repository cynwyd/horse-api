# Running the horse-api container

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

The API is then available at `http://localhost:8000/`. The `GET /` endpoint returns a JSON health message and can be used as the health check path.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The application runs as the non-root user `appuser`.
- uvicorn listens on `0.0.0.0:8000`.
- `/app/VERSION` contains the UTC build timestamp. To read it: `docker run --rm horse-api cat /app/VERSION`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If you add any, store them in AWS Secrets Manager. Inject them with [ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS secrets handling](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not hardcode them in the image.
