# horse-api-r36ib – Docker instructions

FastAPI service served by Uvicorn on port 8000. It exposes `GET /`, which also works as the health check endpoint.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-r36ib .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-r36ib
curl http://localhost:8000/
```

Uvicorn binds to `0.0.0.0:8000` inside the container.

## VERSION file

The build writes a `VERSION` file containing the UTC build timestamp to `/app/VERSION`.

```
docker run --rm horse-api-r36ib cat /app/VERSION
```

## Environment variables

The application doesn't require any environment variables.

For secrets in AWS, use [ECS with Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS security best practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
