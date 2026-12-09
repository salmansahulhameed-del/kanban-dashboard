# Kanban Dashboard – Docker & Jenkins CI/CD on AWS

## 1. Project Overview

This project demonstrates the deployment of a React-based Kanban Dashboard application using Docker, Jenkins CI/CD, and AWS EC2.

The main objective is to automate the application build, testing, Docker image creation, image publishing, and deployment process using a Jenkins CI/CD pipeline.

Whenever new code changes are pushed to GitHub, Jenkins automatically detects the changes and deploys the updated application on AWS EC2.

## 2. Project Objectives

- Containerize the React application using Docker.
- Create an automated CI/CD pipeline using Jenkins.
- Integrate GitHub with Jenkins.
- Build and test Docker images.
- Push Docker images to Docker Hub.
- Deploy the application on AWS EC2.
- Implement automatic deployment using Jenkins Poll SCM.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| React | Frontend application |
| TypeScript | Programming language |
| Vite | Frontend build tool |
| Docker | Application containerization |
| Jenkins | CI/CD automation |
| GitHub | Source code management |
| Docker Hub | Docker image repository |
| AWS EC2 | Cloud deployment |
| Ubuntu 24.04 | Server operating system |
| Nginx | Web server |

## 4. Project Architecture

The application follows this CI/CD workflow:

```text
Developer
    |
    v
GitHub Repository
    |
    v
Jenkins CI/CD Pipeline
    |
    v
Checkout Source Code
    |
    v
Build Docker Image
    |
    v
Test Docker Image
    |
    v
Push Image to Docker Hub
    |
    v
AWS EC2 Instance
    |
    v
Deploy Docker Container
    |
    v
Live Kanban Dashboard
```

## 5. AWS Infrastructure

The project is deployed using AWS EC2 with the following configuration:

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

## 6. Docker Implementation

A multi-stage Dockerfile is used to build and deploy the application.

**Build Stage:**
- Uses Node.js 22 Alpine.
- Installs application dependencies.
- Builds the React application using Vite.

**Production Stage:**
- Uses Nginx Unprivileged.
- Copies the production build files.
- Serves the application through port 8080 inside the container.

**Port Configuration:**
- Container Port: 8080
- EC2 Application Port: 8082

## 7. Jenkins CI/CD Pipeline

The Jenkins pipeline automates the complete deployment process.

### Pipeline Stages

**Stage 1 – Checkout Code**

Retrieves the latest source code from the GitHub repository.

**Stage 2 – Build Docker Image**

Builds the Docker image using the project Dockerfile.

**Stage 3 – Test Docker Image**

Verifies that the Docker image has been successfully created.

**Stage 4 – Push to Docker Hub**

Authenticates with Docker Hub and pushes the generated image.

**Stage 5 – Deploy to EC2**

Pulls the Docker image from Docker Hub and deploys the application container on AWS EC2.

## 8. Automatic Deployment

Jenkins Poll SCM is configured to monitor the GitHub repository.

Polling Schedule:

```text
H/2 * * * *
```

Jenkins checks the repository approximately every two minutes and automatically triggers a new pipeline build when changes are detected.

## 9. Project Repositories and Deployment

**GitHub Repository:**

https://github.com/salmansahulhameed-del/kanban-dashboard

**Docker Hub Repository:**

https://hub.docker.com/r/salmansahul26/kanban-dashboard

**Live Application URL:**

http://13.234.217.242:8082

**AWS EC2 Public IP:**

13.234.217.242

## 10. Project Directory Structure

```text
kanban-dashboard/
│
├── public/
├── src/
├── Dockerfile
├── .dockerignore
├── Jenkinsfile
├── README.md
├── package.json
├── package-lock.json
└── vite.config.ts
```

## 11. Key Learning Outcomes

- Understanding cloud-based application deployment.
- Building and managing Docker containers.
- Creating multi-stage Docker builds.
- Configuring Jenkins CI/CD pipelines.
- Integrating GitHub with Jenkins.
- Managing Docker images using Docker Hub.
- Deploying applications on AWS EC2.
- Automating application deployment using Poll SCM.
- Understanding the end-to-end CI/CD workflow.

## 12. Project Result

The Kanban Dashboard application was successfully containerized using Docker and deployed on AWS EC2 through a Jenkins CI/CD pipeline.

Automatic deployment was also tested by pushing a code change to GitHub and verifying that Jenkins triggered a successful build and updated the live application.

---

**Project developed as part of the HCL GUVI Cloud Computing Program.**