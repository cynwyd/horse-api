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

Test the application:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Notes

- The image contains `/app/VERSION`, which holds the UTC build timestamp. Check it with `docker run --rm horse-api cat /app/VERSION`.
- The application binds to `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- The application requires no environment variables. If you add secrets later, supply them through AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.
- Health check endpoint: `GET /` returns HTTP 200.
