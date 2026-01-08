# Terraform Kubernetes NGINX (Deployment + NodePort)

This repo provisions a simple Kubernetes application using **Terraform** and the **HashiCorp Kubernetes provider**.  
It deploys an **NGINX** Deployment (2 replicas by default) and exposes it via a **NodePort** Service.

## What it Deploys
- **Kubernetes Deployment**
  - Image: `nginx:alpine`
  - Replicas: `2`
  - Container port: `80`
- **Kubernetes Service**
  - Type: `NodePort`
  - NodePort: `30080`
  - Targets container port `80`

## How it Works
The root module calls the `kubernetes/` module, and uses your local kubeconfig:

- `config_path = "~/.kube/config"`
- `config_context = "docker-desktop"`

> You can change the context if you’re using kind/minikube/EKS, etc.

## Repo Structure
```text
.
├── root/                 # Root module (calls kubernetes module)
└── kubernetes/           # Module that creates Deployment + Service

