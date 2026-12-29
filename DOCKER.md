# horse-api Docker Instructions

FastAPI application served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py`, and `requirements.txt`).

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

- The container runs as the non-root user `appuser` and binds to `0.0.0.0:8000`.
- A `/app/VERSION` file containing the image build timestamp (UTC) is included in the image.
- Health check endpoint: `GET /` (HTTP 200).
- Environment variables: none required.
- Secrets: the application uses none. If you add secrets later, inject them with AWS Secrets Manager through ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.
