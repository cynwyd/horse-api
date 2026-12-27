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

Then test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and uvicorn.
- The app listens on `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- A `/app/VERSION` file containing the UTC build timestamp is generated at build time.
  To read it: `docker run --rm horse-api cat /app/VERSION`
- Service name: `api-dtae3`.

## Environment variables

None are required.

## Secrets

The application uses no secrets. If secrets are added later, inject them at runtime. Use AWS Secrets Manager with ECS ([docs](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)) or EKS ([docs](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)). Do not bake secrets into the image.
