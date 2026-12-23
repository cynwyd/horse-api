# horse-api-w1qt8 – Docker Instructions

FastAPI service served by Uvicorn on port 8000. The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build

Run from the root of the extracted source directory:

```
docker build -t horse-api-w1qt8 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-w1qt8
```

Test:

```
curl http://localhost:8000/
```

The expected response is `{"status":"healthy","message":"Hello from inside the container!"}`.

## Configuration

- Port: 8000 (HTTP). Health check path: `/` (expects HTTP 200).
- Environment variables: none required.
- Secrets: none used. If secrets are added later, use AWS Secrets Manager with ECS or EKS secret injection.
- Persistent storage: none required.
- The container runs as the non-root user `appuser` and logs to stdout/stderr.
