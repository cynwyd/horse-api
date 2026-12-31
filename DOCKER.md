# horse-api-pxbzi – Docker Instructions

FastAPI service served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (where `Dockerfile` is located).

```
# From the root of the extracted source archive:
docker build -t horse-api-pxbzi .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-pxbzi
```

Test:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3)
- Runs as non-root user `appuser`
- Listens on `0.0.0.0:8000`
- Health check endpoint: `GET /` (HTTP 200)
- A `/app/VERSION` file containing the UTC build timestamp is baked into the image:
  `docker run --rm horse-api-pxbzi cat /app/VERSION`
- The repository has no `index.js`. The `0.0.0.0` binding is set in the uvicorn start command.

## Environment variables

None required.

## Secrets

The application uses no secrets. If you add any, inject them at runtime with
[AWS Secrets Manager through ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
Do not bake them into the image.
