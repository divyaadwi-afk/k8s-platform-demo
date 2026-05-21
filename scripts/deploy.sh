#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
NAMESPACE=demo-platform

echo "Applying namespace..."
kubectl apply -f "$ROOT_DIR/namespace.yaml"

echo "Applying ConfigMap and Secret..."
kubectl apply -f "$ROOT_DIR/configmap.yaml" -n $NAMESPACE
kubectl apply -f "$ROOT_DIR/secret.yaml" -n $NAMESPACE

echo "Deploying application manifests..."
kubectl apply -f "$ROOT_DIR/deployment.yaml" -n $NAMESPACE
kubectl apply -f "$ROOT_DIR/service.yaml" -n $NAMESPACE
kubectl apply -f "$ROOT_DIR/ingress.yaml" -n $NAMESPACE || true
kubectl apply -f "$ROOT_DIR/hpa.yaml" -n $NAMESPACE

echo "Done. To view resources: kubectl get all -n $NAMESPACE"
