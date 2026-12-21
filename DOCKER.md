# horse-api-cmhij: Docker instructions

FastAPI application served by Uvicorn on port 8000.

## Build

The build context is the root of the source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-cmhij .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-cmhij
```

Test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The container runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- `/app/VERSION` contains the UTC timestamp of the image build. Read it with:
  `docker run --rm horse-api-cmhij cat /app/VERSION`
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

The application reads no environment variables. If you add secrets later, inject them with AWS Secrets Manager through ECS secrets or EKS (Secrets Manager or KMS encryption). Do not bake them into the image.
