# horse-api — Docker Build & Run Guide

## Overview

A lightweight FastAPI HTTP API served by Uvicorn. The image includes a `VERSION` file at `/app/VERSION` containing the UTC timestamp of when the image was built.

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

## Build

The build context must be the root of the extracted source directory (where `main.py` and `requirements.txt` reside).

```bash
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```bash
docker run -p 8000:8000 horse-api
```

The API will be available at: http://localhost:8000

## Verify

```bash
# Health check
curl http://localhost:8000/

# Expected response:
# {"status":"healthy","message":"Hello from inside the container!"}

# Check the VERSION file inside the container
docker run --rm horse-api cat /app/VERSION
```

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application served by Uvicorn |

## Environment Variables

No environment variables are required to run this application.

## Notes

- The application runs as a non-root user (`appuser`) for security.
- The `VERSION` file at `/app/VERSION` contains the UTC build timestamp in ISO 8601 format (e.g., `2024-01-15T10:30:00Z`).
- For production deployments on ECS or EKS, no secrets management is required for this application as it has no external dependencies.
