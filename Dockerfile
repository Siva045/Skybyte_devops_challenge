FROM python:3.13-slim

# Prevent Python from writing .pyc files and enable unbuffered logs
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Create a non-root user
RUN useradd --create-home --shell /bin/bash appuser

# Copy dependency file first for better layer caching
COPY app/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copy application source
COPY app/ .

# Change ownership
RUN chown -R appuser:appuser /app

# Switch to non-root user
USER appuser

# Application will use port 8080
EXPOSE 8080

CMD ["python", "main.py"]
