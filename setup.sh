#!/usr/bin/env bash

set -euo pipefail

echo "======================================"
echo " Skybyte DevOps Setup"
echo "======================================"

# Check required tools
for cmd in docker kubectl helm terraform kind; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Error: $cmd is not installed."
    exit 1
  fi
done

echo "✓ Required tools are installed"

# Verify Kind cluster
kubectl cluster-info >/dev/null 2>&1 || {
  echo "Error: Kubernetes cluster is not reachable."
  exit 1
}

echo "✓ Kubernetes cluster is reachable"

echo "==> Building Docker image"
docker build -t skybyte/app:latest .

echo "==> Validating Terraform"
terraform -chdir=terraform init -backend=false
terraform -chdir=terraform validate

echo "==> Applying Terraform"
terraform -chdir=terraform apply -auto-approve

echo "==> Linting Helm chart"
helm lint helm/skybyte-app

echo "==> Deploying application"
helm upgrade --install skybyte-app helm/skybyte-app \
  --namespace devops-challenge \
  --create-namespace

echo "==> Waiting for deployment"
kubectl rollout status deployment/skybyte-app \
  -n devops-challenge \
  --timeout=120s

echo "======================================"
echo " Deployment completed successfully"
echo "======================================"
