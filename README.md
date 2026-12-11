# Kanban Dashboard â€“ End-to-End DevOps Project

## 1. Project Overview

This project demonstrates the containerization, automation, security scanning, and deployment of a React-based Kanban Dashboard application using Docker, GitHub Actions, Jenkins, AWS EC2, and Kubernetes.

The project implements DevOps practices covering:

- Docker-based application containerization.
- CI automation using GitHub Actions.
- Container vulnerability scanning using Trivy.
- CI/CD deployment using Jenkins.
- Cloud hosting on AWS EC2.
- Kubernetes deployment and service management.
- Horizontal Pod Autoscaling (HPA).
- Application availability and self-healing.

## 2. Project Objectives

- Containerize the React application using Docker.
- Build an automated CI workflow using GitHub Actions.
- Scan Docker images for security vulnerabilities.
- Integrate GitHub with Jenkins.
- Publish Docker images to Docker Hub.
- Deploy the application on AWS EC2.
- Orchestrate containers using Kubernetes.
- Configure automatic scaling based on CPU utilization.
- Demonstrate Kubernetes self-healing.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| React | Frontend application |
| TypeScript | Programming language |
| Vite | Frontend build tool |
| Docker | Containerization |
| Nginx | Production web server |
| GitHub Actions | CI automation |
| Trivy | Container security scanning |
| Jenkins | CI/CD automation |
| GitHub | Source code management |
| Docker Hub | Container image registry |
| AWS EC2 | Cloud deployment |
| Kubernetes | Container orchestration |
| Metrics Server | Kubernetes resource metrics |
| HPA | Automatic pod scaling |
| Ubuntu 24.04 | Server operating system |

## 4. DevOps Architecture

The application follows an end-to-end DevOps workflow.

![Kanban Dashboard DevOps Architecture](https://raw.githubusercontent.com/salmansahulhameed-del/kanban-dashboard/main/docs/devops-architecture.png)

## 5. Docker Implementation

A multi-stage Dockerfile is used to build and deploy the application.

### Build Stage
- Uses Node.js 22 Alpine.
- Installs dependencies using `npm ci`.
- Builds the React application using Vite.

### Production Stage
- Uses Nginx Unprivileged.
- Copies production build files.
- Serves the application through container port 8080.
- Includes a Docker health check.

### Docker Image

Docker Hub Repository:

https://hub.docker.com/r/salmansahul26/kanban-dashboard

Image:

`salmansahul26/kanban-dashboard:v1.0`

## 6. GitHub Actions CI Pipeline

GitHub Actions is configured to run automatically when code is pushed to the main branch or when a pull request targets main.

### CI Pipeline Stages

1. Checkout source code.
2. Build the Docker image.
3. Scan the Docker image using Trivy.
4. Fail the workflow if HIGH or CRITICAL vulnerabilities are detected.

The workflow is available at:

`.github/workflows/docker-ci.yml`

## 7. Container Security with Trivy

Trivy is integrated into the CI workflow to identify vulnerabilities in the Docker image.

Security scan configuration:
- Scan type: Docker image.
- Scanner: Trivy.
- Severity levels: HIGH and CRITICAL.
- Exit code: 1 when matching vulnerabilities are detected.

A local scan of the tested Docker image reported zero HIGH and CRITICAL vulnerabilities.

## 8. AWS Infrastructure

The project uses AWS EC2 for cloud deployment.

| Component | Configuration |
|---|---|
| AWS Region | Asia Pacific (Mumbai) |
| VPC Name | GUVI-CICD-VPC |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet | 10.0.2.0/24 |
| EC2 Instance | GUVI-Jenkins-Server |
| Instance Type | t3.medium |
| Operating System | Ubuntu Server 24.04 LTS |

## 9. Jenkins CI/CD Pipeline

Jenkins is used for automating application deployment on AWS EC2.

The documented pipeline workflow includes:

1. Checkout source code from GitHub.
2. Build the Docker image.
3. Test the generated image.
4. Push the image to Docker Hub.
5. Deploy the application container on AWS EC2.

### Automatic Deployment

Jenkins Poll SCM is configured with the following schedule:

```text
H/2 * * * *
```

This checks the repository approximately every two minutes for changes.

## 10. Kubernetes Implementation

The application is deployed locally on a Kubernetes cluster using Docker Desktop Kubernetes with a kind-based node.

### Kubernetes Deployment

Manifest: `deployment.yaml`

Configuration:
- Deployment name: `kanban-dashboard`
- Docker image: `salmansahul26/kanban-dashboard:v1.0`
- Container port: 8080
- CPU request: 100m
- CPU limit: 500m
- Memory request: 64Mi
- Memory limit: 128Mi

### Kubernetes Service

Manifest: `service.yaml`

Configuration:
- Service name: `kanban-service`
- Service type: NodePort
- Service port: 8080
- Target port: 8080
- NodePort: 30080

To access the application locally through port forwarding:

```powershell
kubectl port-forward service/kanban-service 8085:8080
```

Open:

`http://localhost:8085`

Keep the port-forward terminal running while accessing the application.

## 11. Kubernetes Self-Healing

Kubernetes Deployment maintains the desired number of application replicas.

When a running application pod was deleted, Kubernetes automatically created a replacement pod.

This demonstrated Kubernetes self-healing functionality.

## 12. Horizontal Pod Autoscaling (HPA)

Manifest: `hpa.yaml`

HPA automatically adjusts the number of application pods based on CPU utilization.

| Configuration | Value |
|---|---|
| Minimum Replicas | 2 |
| Maximum Replicas | 5 |
| CPU Utilization Target | 50% |

### Resource Metrics

Metrics Server provides CPU and memory usage information to Kubernetes.

Verify metrics:

```powershell
kubectl top pods
```

### HPA Verification

```powershell
kubectl get hpa
kubectl describe hpa kanban-dashboard
```

### Scaling Test

CPU load was generated inside an application pod to test autoscaling.

Observed results:
- HPA detected CPU utilization above the target.
- Replicas increased from 2 to 4 and then 5.
- After stopping the CPU load, replicas scaled down to 2.

Both scale-up and scale-down behavior were successfully demonstrated.

**Note:** The local learning cluster uses the Metrics Server `--kubelet-insecure-tls` workaround because of local kubelet certificate configuration. This is not recommended for production clusters.

## 13. Project Repositories and Deployment

**GitHub Repository**

https://github.com/salmansahulhameed-del/kanban-dashboard

**Docker Hub Repository**

https://hub.docker.com/r/salmansahul26/kanban-dashboard

**AWS EC2 Application**

http://13.234.217.242:8082

## 14. Project Screenshots

### Application Dashboard
![Kanban Dashboard](docs/screenshots/dashboard.png)

### GitHub Actions CI Pipeline
![GitHub Actions](docs/screenshots/github-actions.png)

### Docker Hub Repository
![Docker Hub](docs/screenshots/docker-hub.png)

### Jenkins CI/CD Pipeline
![Jenkins Pipeline](docs/screenshots/jenkins-pipeline.png)

### Kubernetes Pods
![Kubernetes Pods](docs/screenshots/kubernetes-pods.png)

### Kubernetes HPA Auto-scaling
![Kubernetes HPA](docs/screenshots/kubernetes-hpa.png)

## 15. Project Directory Structure

```text
kanban-dashboard/
â”‚
â”œâ”€â”€ public/
â”œâ”€â”€ src/
â”œâ”€â”€ docs/
â”‚   â””â”€â”€ devops-architecture.png
â”œâ”€â”€ .github/
â”‚   â””â”€â”€ workflows/
â”‚       â””â”€â”€ docker-ci.yml
â”œâ”€â”€ Dockerfile
â”œâ”€â”€ .dockerignore
â”œâ”€â”€ Jenkinsfile
â”œâ”€â”€ deployment.yaml
â”œâ”€â”€ service.yaml
â”œâ”€â”€ hpa.yaml
â”œâ”€â”€ README.md
â”œâ”€â”€ package.json
â”œâ”€â”€ package-lock.json
â””â”€â”€ vite.config.ts
```

## 16. Key Learning Outcomes

- Docker containerization and multi-stage builds.
- Docker image security scanning with Trivy.
- CI automation using GitHub Actions.
- Jenkins CI/CD concepts.
- Docker Hub image publishing.
- AWS EC2 application deployment.
- Kubernetes Deployments and Services.
- Kubernetes self-healing.
- Resource requests and limits.
- Metrics Server integration.
- Horizontal Pod Autoscaling.
- Git-based version control and collaboration.

## 17. Project Result

The React-based Kanban Dashboard was containerized using Docker and deployed on AWS EC2.

GitHub Actions was configured for Docker image building and Trivy security scanning. Kubernetes deployment, service exposure, pod self-healing, resource monitoring, and HPA scaling were also implemented and tested in the local Kubernetes environment.

---

**Project developed as part of the HCL GUVI Cloud Computing Program.**


