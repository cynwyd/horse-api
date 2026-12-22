# horse-api (horse-api-88qxv) - Docker Instructions

FastAPI application served by Uvicorn on port 8000.

## Build

```
# From the root of the extracted source archive:
docker build -t horse-api-88qxv .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-88qxv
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- The app runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- A `VERSION` file with the UTC build timestamp is generated at `/app/VERSION` during the image build.
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

None required.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.
