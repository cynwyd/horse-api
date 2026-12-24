# horse-api-5tt4f – Docker instructions

FastAPI application served by Uvicorn on port 8000, built on Amazon Linux 2023.
The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-5tt4f .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-5tt4f
```

Test:

```
curl http://localhost:8000/
# {"status":"healthy","message":"Hello from inside the container!"}
```

Check the build timestamp:

```
docker run --rm horse-api-5tt4f cat /app/VERSION
```

## Configuration

- Port: 8000 (HTTP). Health check path: `/` (expects 200).
- Bind address: `0.0.0.0` (set in the Dockerfile CMD).
- Environment variables: none required.
- Secrets: the application uses none. If you add any, inject them with AWS Secrets Manager through ECS secrets or EKS.
- Persistent storage: none required.
