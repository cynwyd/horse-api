# horse-api-vvcil Docker Instructions

FastAPI application served by uvicorn on port 8000. The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-vvcil .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-vvcil
```

Test the application:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

Check the build version:

```
docker run --rm horse-api-vvcil cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than hardcoding them.
