FROM public.ecr.aws/amazonlinux/amazonlinux:latest AS builder

RUN dnf update -y && \
    dnf install -y python3 python3-pip python3-devel shadow-utils && \
    dnf clean all

WORKDIR /build

COPY --chown=root:root requirements.txt .

RUN pip3 install --no-cache-dir --prefix=/install -r requirements.txt

# ---- Runtime stage ----
FROM public.ecr.aws/amazonlinux/amazonlinux:latest

RUN dnf update -y && \
    dnf install -y python3 shadow-utils && \
    dnf clean all

RUN groupadd -r appuser && useradd -r -g appuser appuser

WORKDIR /app

# Copy installed Python packages from builder
COPY --chown=appuser:appuser --from=builder /install /usr/local

# Copy application source
COPY --chown=appuser:appuser main.py .
COPY --chown=appuser:appuser requirements.txt .

# Write VERSION file with current timestamp
RUN date -u +"%Y-%m-%dT%H:%M:%SZ" > /app/VERSION && \
    chown appuser:appuser /app/VERSION

LABEL service="horse-api-djkv1"

USER appuser

EXPOSE 8000

CMD ["python3", "-m", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
