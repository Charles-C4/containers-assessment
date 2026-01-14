#!/bin/bash
echo "🧹 Cleaning up Kubernetes resources..."
kubectl delete namespace muchtodo
echo "✨ Namespace 'muchtodo' and all its resources have been removed."
