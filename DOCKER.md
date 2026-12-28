# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000. The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory (where `Dockerfile` is located).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the application:

```
curl http://localhost:8000/
```

Check the build version:

```
docker run --rm --entrypoint cat horse-api /app/VERSION
```

## Environment variables

None required. The application reads no environment variables and has no external dependencies.

## Secrets

No secrets are used. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.

## Health check

`GET /` returns HTTP 200 with a JSON status message.
