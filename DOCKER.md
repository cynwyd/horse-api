# Docker Instructions — horse-api-0zx1g

## Overview

This is a FastAPI-based REST API served by Uvicorn on port **8000**, running as a non-root user (`appuser`) inside an Amazon Linux 2023 container.

A `VERSION` file containing the build timestamp (UTC, ISO 8601) is embedded at `/app/VERSION` inside the image.

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-0zx1g .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-0zx1g
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required for the application to start. The following can be used to override runtime behaviour via ECS task definitions or Kubernetes manifests:

| Variable | Description | Default |
|---|---|---|
| *(none currently required)* | | |

> **Secret handling:** For any secrets added in future, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [AWS Secrets Manager / KMS with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do **not** pass secrets as plain environment variables.

---

## Exposed Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP | FastAPI application (Uvicorn) |

---

## VERSION File

The image contains a `/app/VERSION` file with the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-0zx1g cat /app/VERSION
```
