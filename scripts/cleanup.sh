#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
NAMESPACE=demo-platform

echo "Deleting demo resources in namespace $NAMESPACE..."
kubectl delete -f "$ROOT_DIR/hpa.yaml" -n $NAMESPACE --ignore-not-found
kubectl delete -f "$ROOT_DIR/ingress.yaml" -n $NAMESPACE --ignore-not-found
kubectl delete -f "$ROOT_DIR/service.yaml" -n $NAMESPACE --ignore-not-found
kubectl delete -f "$ROOT_DIR/deployment.yaml" -n $NAMESPACE --ignore-not-found
kubectl delete -f "$ROOT_DIR/configmap.yaml" -n $NAMESPACE --ignore-not-found
kubectl delete -f "$ROOT_DIR/secret.yaml" -n $NAMESPACE --ignore-not-found

echo "Optionally delete the namespace itself: kubectl delete namespace $NAMESPACE"

echo "Cleanup complete."
