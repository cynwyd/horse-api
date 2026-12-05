# Docker Build and Run Instructions

## Overview

**Service:** horse-api-bxol7  
**Language:** Python 3  
**Framework:** FastAPI (served by Uvicorn)  
**Port:** 8000 (HTTP)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-bxol7 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-bxol7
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
docker run --rm horse-api-bxol7 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. All configuration is self-contained.

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0:8000` to accept connections from all interfaces.
- For production deployments on ECS or EKS, refer to the generated IaC templates.
- For secret management, use:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
