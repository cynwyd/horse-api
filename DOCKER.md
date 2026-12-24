# Docker Instructions

FastAPI service (`api-jif8z`) served with Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-jif8z .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-jif8z
```

Test the service:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Notes

- The image contains `/app/VERSION`, which holds the UTC build timestamp.
  Check it with: `docker run --rm --entrypoint cat horse-api-jif8z /app/VERSION`
- Uvicorn binds to `0.0.0.0:8000`. The repository has no `index.js`, so this bind address is set in the Dockerfile `CMD`.
- The container runs as the non-root user `appuser`.
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

The application doesn't read any environment variables.

## Secrets

The application needs no secrets. If you add some, store them in AWS Secrets Manager and inject them with
[ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or on EKS with [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
