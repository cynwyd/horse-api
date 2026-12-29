# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- Runs as non-root user `appuser`.
- Listens on `0.0.0.0:8000`.
- A `VERSION` file containing the UTC build timestamp is included at `/app/VERSION`.
  Check it with: `docker run --rm horse-api cat /app/VERSION`
- Suggested service name: `api-evq0i`

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. For any secrets added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
