# Deploy Nginx on Kubernetes using Minikube

## Project Overview
Deployed an Nginx web application on a local Kubernetes
cluster using Minikube and Docker.

## Technologies Used
- Kubernetes
- Minikube
- Docker
- kubectl
- Nginx
- YAML

## Project Details
- Created a Kubernetes Deployment.
- Configured 3 Nginx replicas.
- Created a NodePort Service.
- Exposed Nginx on port 30080.
- Verified all 3 Pods were Running.
- Accessed the Nginx welcome page through a browser.

## Project Files
- deployment.yaml - Defines the Nginx Deployment.
- service.yaml - Exposes the Nginx application.

## Deployment Commands

Start Kubernetes: ```bash minikube start --driver=docker ```
