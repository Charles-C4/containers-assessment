# 📝 MuchToDo: Full-Stack Kubernetes Deployment Guide
### By Charles Chukwuleta | Cloud & DevOps Engineer 🇳🇬

This repository contains a production-ready deployment of the **MuchToDo** application. It serves as a learning guide for Junior DevOps engineers to understand containerization, persistent storage, and Kubernetes networking.

---

## 🏗️ Project Architecture
The application consists of a **Golang Backend** and a **MongoDB Database**.
- **Namespace:** Isolated environment (`muchtodo`).
- **Persistence:** Data is stored on a 1Gi Persistent Volume (PVC).
- **Security:** Database credentials are managed via Kubernetes Secrets.
- **Routing:** NGINX Ingress Controller maps the app to `http://localhost`.



---

## 🛠️ Prerequisites
Before you begin, ensure you have the following installed:
- **Docker Desktop**
- **WSL2** (For Windows users)
- **kubectl**
- **kind** (Kubernetes in Docker)

---

## 🚀 Getting Started

### 1. Prepare the Cluster
Create a Kind cluster with port mapping enabled (to allow Ingress to work):
```bash
kind create cluster --name muchtodo-cluster --config kind-config.yaml
```

### 2. Build the Application
Build your Docker image locally:
```bash
./scripts/docker-build.sh
```

### 3. Deploy the Infrastructure
Use the automated script to deploy the entire stack:
```bash
./scripts/k8s-deploy.sh
```
*This script handles namespaces, secrets, storage, and the backend/frontend services.*

---

## 📂 Folder Structure
```text
.
├── Dockerfile              # Backend container definition
├── docker-compose.yaml     # Local development setup
├── kubernetes/
│   ├── namespace.yaml      # Cluster isolation
│   ├── mongodb/            # Database manifests (PVC, Secret, Deployment)
│   └── backend/            # API manifests (Deployment, Service, Ingress)
└── scripts/                # Automation shell scripts
```

---

## 🔍 Verification
Once deployed, check your pods:
```bash
kubectl get pods -n muchtodo
```

Verify the connection to the database:
```bash
kubectl logs deployment/backend-api -n muchtodo
```

---

## 🌐 Accessing the App
Thanks to the **NGINX Ingress Controller**, you don't need to use complex port-forwarding. Simply open your browser and visit:
👉 **http://localhost/**

---

## 🛡️ About the Author
I'm **Charles Chukwuleta**, a Cloud & DevOps Engineer and Tech Entrepreneur. I am the founder of **BetProtector**, a tool designed to help individuals overcome gambling addiction through technical guardrails.

Connect with me on X:@DevOpscharles  or follow my brand **De Tech Healer**.
