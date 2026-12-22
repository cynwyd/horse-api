# horse-api-2veet – Docker Instructions

FastAPI application served by Uvicorn on port 8000. The image contains a `/app/VERSION` file with the build timestamp (UTC).

## Build

```
# From the root of the extracted source archive:
docker build -t horse-api-2veet .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-2veet
```

Test:

```
curl http://localhost:8000/
```

Check the build version:

```
docker run --rm --entrypoint cat horse-api-2veet /app/VERSION
```

## Environment variables

None required.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
