# Running horse-api with Docker

The application is a FastAPI service served by uvicorn on port 8000. The image also contains `/app/VERSION`, which holds the UTC build timestamp.

## Build

The build context must be the root of the source directory, which is the directory containing the `Dockerfile`.

```
# From the root of the extracted source archive:
docker build -t horse-api-uittj .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-uittj
```

Then open `http://localhost:8000/`. The response is `{"status":"healthy","message":"Hello from inside the container!"}`.

## Check the VERSION file

```
docker run --rm --entrypoint cat horse-api-uittj /app/VERSION
```

## Environment variables

The application does not read any environment variables.

## Secrets

The application has no secrets. If you add any, store them in AWS Secrets Manager and inject them with ECS secrets (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Don't put them in the image.

## Health check

Use `GET /`, which returns HTTP 200.
