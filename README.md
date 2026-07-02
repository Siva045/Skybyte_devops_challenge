# Skybyte DevOps Challenge

## Overview

This repository contains my solution for the Skybyte DevOps Engineer Challenge.

The objective was to audit, secure, containerize, deploy, observe, and automate the deployment of a Python Flask application using modern DevOps practices.

---

# Repository Structure

```
.
├── app/
├── helm/
├── terraform/
├── policies/
├── .github/workflows/
├── Dockerfile
├── setup.sh
├── system-checks.sh
├── AUDIT.md
├── DECISIONS.md
├── README.md
└── CHALLENGE.md
```

---

# Improvements Implemented

## Security

- Container runs as a non-root user.
- Docker image hardened.
- API Token removed from Helm values.
- Kubernetes Secret managed through Terraform.
- Added Kubernetes SecurityContext.
- Added Kyverno policies.
- Removed hardcoded secrets.

---

## Kubernetes

- Helm deployment updated.
- Liveness Probe added.
- Readiness Probe added.
- Resource Requests and Limits configured.
- Security Context configured.
- Termination Grace Period configured.

---

## Observability

- Added `/metrics` endpoint.
- Added Prometheus metrics.
- HTTP request counter.
- Request duration histogram.
- Existing `/healthz` endpoint retained.

---

## CI/CD

GitHub Actions pipeline includes:

- Ruff linting
- Pytest
- Helm lint
- Terraform validation
- Terraform format check
- Docker image build
- Trivy security scan

---

## Infrastructure

Terraform provisions:

- Kubernetes Namespace
- Resource Quota
- Kubernetes Secret

---

## Policy Enforcement

Kyverno policies enforce:

- Containers must run as non-root.
- CPU and Memory requests are mandatory.
- CPU and Memory limits are mandatory.

---

# Prerequisites

Install the following:

- Docker
Home


Health

curl http://localhost:8080/healthz
```

Metrics

```bash
curl http://localhost:8080/metrics
```bash
curl http://localhost:8080/
```
```

```bash
---

# Run System Checks

```bash
chmod +x system-checks.sh

./system-checks.sh
```
- Kind

---

# Run Tests

```bash
pytest app/tests
```

---

# CI Pipeline

The pipeline automatically performs:

- Ruff Lint
- kubectl
- Helm
- Unit Tests
- Terraform
- Helm Lint
- Python 3.9+
- Terraform Validation
- Git

---
- Terraform Format Check
- Docker Build

- Trivy Image Scan

---

# Clone Repository
# Monitoring

The application exposes Prometheus metrics on:

```
/metrics
```

Metrics include:

- http_requests_total
- http_request_duration_seconds

---


- No external image registry configured.
- Monitoring stack (Prometheus/Grafana) is not deployed as part of this repository.

---

# Future Improvements

- Deploy Prometheus and Grafana.
- Add Horizontal Pod Autoscaler.
- Implement GitOps using ArgoCD.
- Add Integration Tests.
- Push Docker images to a container registry.
- Add Kubernetes Network Policies.
- Add TLS using Ingress.

---

# Author

**Siva Arunachalam**

AWS Certified Solutions Architect – Associate

DevOps Engineer | AWS | Docker | Kubernetes | Terraform | Jenkins | GitHub Actions | Python- Local deployment requires loading Docker images into Kind.
# Documentation

# Known Limitations
Additional project documentation:

- AUDIT.md
- DECISIONS.md

---

# Assumptions

- Local Kubernetes cluster uses Kind.
- Images are loaded into Kind using:

```bash
kind load docker-image
```


- Terraform is used only for Kubernetes resources.

---

```bash
git clone https://github.com/<your-github-username>/skybyte_devops_challange.git

cd skybyte_devops_challange
```

---

# Build Docker Image


```bash
docker build -t skybyte/app:1.0.0 .
```

Load image into Kind:

```bash
---

# Test Endpoints

kind load docker-image skybyte/app:1.0.0 --name skybyte
```

---

```
# Deploy
kubectl port-forward svc/skybyte-app 8080:80 -n devops-challenge

Run:
```bash

```bash
./setup.sh
```

Or manually:

Port forward:

```bash
terraform -chdir=terraform init
```


terraform -chdir=terraform apply

helm upgrade --install skybyte-app ./helm/skybyte-app \
  --namespace devops-challenge \
  --create-namespace
```

---

# Verify Deployment

```bash
kubectl get pods -n devops-challenge

kubectl get svc -n devops-challenge

