# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`, `main.py` and `requirements.txt`).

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

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Configuration

| Variable | Required | Description |
|----------|----------|-------------|
| `PORT`   | No       | Port uvicorn listens on. Falls back to `8000` if not set. |

The application reads no other environment variables, and it has no secrets or external service dependencies. If secrets are added later, store them in AWS Secrets Manager and inject them with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).

## Notes

- The container runs as the non-root user `appuser`.
- The server listens on `0.0.0.0`.
- A `VERSION` file with the build timestamp (UTC) is created at `/app/VERSION`.
- Health check endpoint: `GET /` returns 200.
