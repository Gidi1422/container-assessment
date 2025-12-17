MuchTodo: Container Assessment Solution

This repository contains the complete solution for the container assessment, including an optimized Docker configuration, local development setup using Docker Compose, and a complete set of Kubernetes manifests for deployment.

The application is a simple Node.js (Express) API that connects to a MongoDB database to manage a list of ToDo items.

Prerequisites

Docker & Docker Compose: Installed and running on your system.

Kubernetes Cluster: Access to a Kubernetes cluster (e.g., using Kind, Minikube, or Docker Desktop Kubernetes).

kubectl: Configured to interact with your cluster.

curl: For testing the API endpoints.

1. Local Development Setup (Docker Compose)

The application can be built and run locally using the provided docker-compose.yml and scripts.

Build and Run

Build the Docker Image:

./scripts/docker-build.sh

Deploy Services with Compose:

./scripts/docker-run.sh

This command builds the backend image (if not already built) and starts both the mongodb and backend services in detached mode.

Testing Local API

The backend is exposed on port 3000 of the host machine.

Check Health:

curl http://localhost:3000/

# Expected Output: MuchTodo Backend API is running and connected to MongoDB.

Create a Todo (POST):

curl -X POST http://localhost:3000/todos -H "Content-Type: application/json" -d '{"text": "Complete the final submission"}'

Retrieve Todos (GET):

curl http://localhost:3000/todos

# Expected Output: JSON array containing the added Todo item.

Cleanup

To stop and remove the Docker containers and network:

docker compose down

2. Kubernetes Deployment

The application is configured for deployment into a dedicated Kubernetes namespace (muchtodo-ns).

Deployment Steps

Build and Push Image (Prerequisite):
Ensure your muchtodo-backend:latest image is available to your Kubernetes cluster (e.g., load it into Kind or push it to a registry).

If using Kind, load the image:

kind load docker-image muchtodo-backend:latest

Deploy all Resources:
Use the deployment script to apply all manifests in the correct order:

./scripts/k8s-deploy.sh

Verification and Access

Verify Status: Check the status of the deployments and pods in the muchtodo-ns namespace.

kubectl get all -n muchtodo-ns

Access via NodePort (Direct Access):
The backend-service is configured as a NodePort on port 30007.
If you are running a local cluster like Minikube, use minikube service backend-service -n muchtodo-ns. Otherwise, access it via http://<Node_IP>:30007/todos.

Access via Ingress (Recommended):
If an Ingress controller (like Nginx) is installed, you can access the application via the configured Ingress hostname/IP. The Ingress routes traffic from / to the backend service.

Cleanup

To tear down all Kubernetes resources:

./scripts/k8s-cleanup.sh

```

```
