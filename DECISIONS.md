# Technical Decisions

## Docker
- Switched to python:3.13-slim.
- Added non-root user.
- Changed application port from 80 to 8080.

## Application
- Added Prometheus metrics endpoint.
- Added request counter and latency histogram.
- Added graceful shutdown.

## Kubernetes
- Added liveness and readiness probes.
- Added CPU and memory requests/limits.
- Added securityContext.
- Added terminationGracePeriodSeconds.

## Terraform
- Removed hardcoded secret from Helm values.
- Managed API token using Kubernetes Secret.

## CI/CD
- Replaced Flake8 with Ruff.
- Added Terraform validation.
- Added Helm lint.
- Added Trivy image scanning.

## Policy
- Added Kyverno policies to enforce non-root execution.
- Required CPU and memory requests/limits.
