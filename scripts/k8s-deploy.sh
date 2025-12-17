#!/bin/bash
set -e

echo "--- Deploying Kubernetes Manifests to muchtodo-app namespace ---"

K8S_DIR="../kubernetes"
MONGO_DIR="${K8S_DIR}/mongodb"
BACKEND_DIR="${K8S_DIR}/backend"
NAMESPACE_FILE="${K8S_DIR}/namespace.yaml"
INGRESS_FILE="${K8S_DIR}/ingress.yaml"

# 1. Apply Namespace
kubectl apply -f $NAMESPACE_FILE

# 2. Apply MongoDB Resources (Secret, ConfigMap, PVC, Service, Deployment)
echo "Applying MongoDB resources..."
kubectl apply -f $MONGO_DIR/mongodb-secret.yaml
kubectl apply -f $MONGO_DIR/mongodb-configmap.yaml
kubectl apply -f $MONGO_DIR/mongodb-pvc.yaml
kubectl apply -f $MONGO_DIR/mongodb-service.yaml
kubectl apply -f $MONGO_DIR/mongodb-deployment.yaml

# 3. Apply Backend Application Resources (Secret, ConfigMap, Service, Deployment)
echo "Applying Backend resources..."
kubectl apply -f $BACKEND_DIR/backend-secret.yaml
kubectl apply -f $BACKEND_DIR/backend-configmap.yaml
kubectl apply -f $BACKEND_DIR/backend-service.yaml
kubectl apply -f $BACKEND_DIR/backend-deployment.yaml

# 4. Apply Ingress last
echo "Applying Ingress..."
kubectl apply -f $INGRESS_FILE

echo " "
echo "✅ Kubernetes resources applied. Check status in the 'muchtodo-app' namespace."
echo "Run 'kubectl get all -n muchtodo-app' for full status."