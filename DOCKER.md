# Docker Build and Run Instructions

## Service: horse-api-hj2l6

A FastAPI HTTP API service served by Uvicorn on port 8000.

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-hj2l6 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-hj2l6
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

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application via Uvicorn    |

---

## VERSION File

The image includes a `/app/VERSION` file containing the build timestamp:

```bash
docker run --rm horse-api-hj2l6 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. Any future configuration should be injected via ECS task definitions or Kubernetes pod specs.

---

## Secret Handling

For production deployments, manage secrets using:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
