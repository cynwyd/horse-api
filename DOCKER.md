# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Then open `http://localhost:8000/`. It returns:

```
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION file

The build writes a UTC timestamp (ISO 8601) to `/app/VERSION` inside the image. To read it:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application doesn't require any environment variables.

## Secrets

The application doesn't use secrets. If you add any, pass them with
[Amazon ECS secrets from AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS security best practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
(Secrets Manager or KMS encryption). Don't bake them into the image.

## Health check

`GET /` returns HTTP 200 when the service is healthy.
