# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000. The image also contains `/app/VERSION`, which holds the UTC build timestamp.

## Build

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

## Check the build timestamp

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

None are required.

## Secrets

The application uses no secrets. If secrets are added later, inject them at runtime with AWS Secrets Manager. See the guides for [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) and [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
