#Use official Python runtime as base image
# python:3.11-slim is smaller and more secure than full python:3.11

# ==================== BUILD STAGE ========================
FROM python:3.11-slim AS builder

# Set working directory in container
WORKDIR /app

# Copy requirements file
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt 

# ==================== RUNTIME STAGE ========================
FROM python:3.11-slim

# Set metadata labels -optional parameters
LABEL maintainer="Docker Class - 10Alytics"
LABEL version="2.0.0"
LABEL description="Multi-container Flask application with MySQL and Redis"

# Set working directory in container
WORKDIR /app

# Install system dependencies (if needed)
# This step is optional for this simple app, but good practice
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy installed Python packages from builder stage
COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --from=builder /usr/local/bin /usr/local/bin


# Copy application code
COPY app2.py .

# Create non-root user for security
# Running as root in containers is a security risk
RUN useradd -m -u 1000 appuser && \
    chown -R appuser:appuser /app

# Switch to non-root user
USER appuser
# Expose port that the app runs on

EXPOSE 5000

# Health check - Docker will check if container is healthy
HEALTHCHECK --interval=10s --timeout=3s --start-period=40s --retries=3 \
    CMD curl -f http://localhost:5000/health || exit 1

# Command to run the application
# Using exec form (JSON array) for proper signal handling

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "--timeout", "60", "--access-logfile", "-", "--error-logfile", "-", "app2:app"]

