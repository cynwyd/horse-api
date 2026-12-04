FROM public.ecr.aws/amazonlinux/amazonlinux:2023

# Install Python 3 and pip
RUN dnf update -y && \
    dnf install -y python3 python3-pip python3-devel shadow-utils && \
    dnf clean all

# Create non-root user
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Set working directory
WORKDIR /app

# Copy and install dependencies
COPY --chown=appuser:appuser requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

# Copy application source
COPY --chown=appuser:appuser main.py .

# Include VERSION file with build timestamp
RUN date -u +"%Y-%m-%dT%H:%M:%SZ" > /app/VERSION && \
    chown appuser:appuser /app/VERSION

# Add service name label with suffix
LABEL service-name="horse-api-d0x3d"

# Switch to non-root user
USER appuser

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
