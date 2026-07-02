#!/usr/bin/env bash

set -euo pipefail

echo "======================================"
echo " Skybyte System Checks"
echo "======================================"

echo "Checking Kubernetes cluster..."
kubectl cluster-info >/dev/null

echo "Checking Pods..."
kubectl get pods -n devops-challenge

echo
echo "Checking Services..."
kubectl get svc -n devops-challenge

echo
echo "Checking Deployment..."
kubectl rollout status deployment/skybyte-app \
  -n devops-challenge \
  --timeout=120s

echo
echo "Port forwarding service..."
kubectl port-forward svc/skybyte-app 8080:80 \
  -n devops-challenge >/tmp/port-forward.log 2>&1 &

PF_PID=$!

sleep 5

echo
echo "Health endpoint:"
curl -f http://localhost:8080/healthz

echo
echo "Metrics endpoint:"
curl -f http://localhost:8080/metrics | head

kill $PF_PID

echo
echo "======================================"
echo "All system checks passed."
echo "======================================"
