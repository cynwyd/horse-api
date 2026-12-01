# Docker Instructions — horse-api-o9etc

## Overview

This is a Python FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.

- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Port:** 8000
- **Service name:** horse-api-o9etc

A `VERSION` file is generated at `/app/VERSION` during the Docker build, containing the UTC timestamp of when the image was built.

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-o9etc .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-o9etc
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

No environment variables are required to start the application. The following can be optionally configured at runtime via ECS task definitions or Kubernetes manifests:

| Variable | Description | Default |
|---|---|---|
| *(none currently required)* | | |

---

## Secrets Handling

For production deployments, manage any future secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## VERSION File

The image includes a `/app/VERSION` file containing the UTC build timestamp:

```bash
docker run --rm horse-api-o9etc cat /app/VERSION
```

Example output:
```
2024-01-15T10:30:00Z
```
