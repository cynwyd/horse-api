# Docker Instructions — horse-api-hnr5q

## Overview

A FastAPI REST API served by Uvicorn, containerized on Amazon Linux 2023.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Port:** `8000`
- **Service Name:** `horse-api-hnr5q`

---

## Build

Run the following command from the root of the extracted source directory:

```bash
docker build -t horse-api-hnr5q .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-hnr5q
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

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp in ISO 8601 UTC format. To inspect it:

```bash
docker run --rm horse-api-hnr5q cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application.

---

## Secret Handling

If secrets are needed in future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn is configured to bind to `0.0.0.0` for container compatibility.
- No `index.js` was found in this repository; the hostname binding is handled via the Uvicorn startup command.
