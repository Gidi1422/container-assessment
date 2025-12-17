#!/bin/bash
set -e

echo "--- Cleaning up all Kubernetes Resources in muchtodo-app namespace ---"

K8S_DIR="../kubernetes"
MONGO_DIR="${K8S_DIR}/mongodb"
BACKEND_DIR="${K8S_DIR}/backend"
NAMESPACE_FILE="${K8S_DIR}/namespace.yaml"
INGRESS_FILE="${K8S_DIR}/ingress.yaml"

# Deletion Order is important (Ingress -> Deployments -> PVC -> Namespace)

# 1. Delete Ingress
kubectl delete -f $INGRESS_FILE --ignore-not-found || true

# 2. Delete Backend Resources
kubectl delete -f $BACKEND_DIR/backend-deployment.yaml --ignore-not-found || true
kubectl delete -f $BACKEND_DIR/backend-service.yaml --ignore-not-found || true
kubectl delete -f $BACKEND_DIR/backend-configmap.yaml --ignore-not-found || true
kubectl delete -f $BACKEND_DIR/backend-secret.yaml --ignore-not-found || true

# 3. Delete MongoDB Resources
kubectl delete -f $MONGO_DIR/mongodb-deployment.yaml --ignore-not-found || true
kubectl delete -f $MONGO_DIR/mongodb-service.yaml --ignore-not-found || true
kubectl delete -f $MONGO_DIR/mongodb-pvc.yaml --ignore-not-found || true 
kubectl delete -f $MONGO_DIR/mongodb-configmap.yaml --ignore-not-found || true
kubectl delete -f $MONGO_DIR/mongodb-secret.yaml --ignore-not-found || true

# 4. Delete Namespace last
kubectl delete -f $NAMESPACE_FILE --ignore-not-found || true

echo "✅ Kubernetes resources cleanup initiated."