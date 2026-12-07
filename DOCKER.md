# Docker Instructions — horse-api-lxtc2

## Overview

This is a FastAPI-based REST API service containerized with Python 3 on Amazon Linux 2023.

- **Service Name:** `horse-api-lxtc2`
- **Framework:** FastAPI
- **Runtime:** Python 3 + uvicorn
- **Exposed Port:** `8000`
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-lxtc2 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-lxtc2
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

## VERSION File

The Docker image includes a `/app/VERSION` file containing the build timestamp (UTC ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-lxtc2 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. All configuration is handled via ECS task definitions or Kubernetes manifests in the deployment pipeline.

---

## Secret Handling

For production deployments, any secrets should be managed via:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The application runs as a non-root `appuser` for security.
- uvicorn binds to `0.0.0.0:8000` for container compatibility.
- Logs are written to stdout and are compatible with ECS/CloudWatch log collection.
