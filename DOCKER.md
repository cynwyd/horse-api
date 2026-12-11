# horse-api-bwcr8 — Docker Build & Run Guide

## Overview

A FastAPI-based HTTP API service served by Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-bwcr8`
- **Port:** `8000` (HTTP)
- **Health check:** `GET /` → HTTP 200
- **VERSION file:** `/app/VERSION` (contains the UTC timestamp from image build time)

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-bwcr8 .
```

---

## Run

```bash
docker run --rm -p 8000:8000 horse-api-bwcr8
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
# Health check
curl http://localhost:8000/

# Expected response:
# {"status":"healthy","message":"Hello from inside the container!"}

# Check the VERSION file inside the container
docker run --rm horse-api-bwcr8 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. All configuration is self-contained.

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn listens on `0.0.0.0:8000` to accept connections from outside the container.
- For production deployments on ECS or EKS, no secrets are required for this service.
