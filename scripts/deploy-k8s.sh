#!/bin/bash
echo "🚀 Starting MuchToDo Kubernetes Deployment..."

# 1. Create Namespace
kubectl apply -f kubernetes/namespace.yaml

# 2. Deploy MongoDB Stack (Secrets, ConfigMaps, PVC, then Deployment)
kubectl apply -f kubernetes/mongodb/mongodb-secret.yaml
kubectl apply -f kubernetes/mongodb/mongodb-configmap.yaml
kubectl apply -f kubernetes/mongodb/mongodb-pvc.yaml
kubectl apply -f kubernetes/mongodb/mongodb-deployment.yaml
kubectl apply -f kubernetes/mongodb/mongodb-service.yaml

# 3. Load Backend Image into Kind (Crucial for local clusters)
echo "📦 Loading Docker image into Kind cluster..."
kind load docker-image muchtodo-backend:latest --name muchtodo-cluster

# 4. Deploy Backend Stack
kubectl apply -f kubernetes/backend/backend-deployment.yaml
kubectl apply -f kubernetes/backend/backend-service.yaml
kubectl apply -f kubernetes/backend/backend-ingress.yaml

echo "⌛ Waiting for pods to be ready..."
kubectl wait --for=condition=ready pod -l app=backend-api -n muchtodo --timeout=60s

echo "✅ MuchToDo is live at http://localhost/"
