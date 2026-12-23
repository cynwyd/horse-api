# Docker instructions for horse-api

FastAPI service (Uvicorn) listening on port 8000. A `VERSION` file with the UTC build timestamp is created at `/app/VERSION` during the image build.

## Build

The build context must be the root of the extracted source directory (the directory that contains the `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test it:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Environment variables

The application does not read any environment variables, so none are required.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake them into the image.

## Health check

`GET /` returns HTTP 200.
