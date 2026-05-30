# ECS Fargate Flask Application

## Project Overview

This project demonstrates the deployment of a containerized Python Flask application on Amazon ECS Fargate using Infrastructure as Code (Terraform).

The application is packaged using Docker, stored in Amazon Elastic Container Registry (ECR), and deployed to Amazon ECS Fargate behind an Application Load Balancer (ALB). GitHub Actions is used to automate the CI/CD pipeline.

This project demonstrates skills in:

- AWS ECS Fargate
- Docker
- Amazon ECR
- Application Load Balancer (ALB)
- Terraform
- GitHub Actions
- Infrastructure as Code (IaC)
- CI/CD Automation
- Cloud Networking

---

## Project Objectives

The goals of this project were:

- Deploy a Flask application to AWS
- Containerize the application using Docker
- Store images in Amazon ECR
- Deploy containers using ECS Fargate
- Provision infrastructure using Terraform
- Configure load balancing and health checks
- Automate deployments using GitHub Actions
- Follow cloud-native best practices

---

## Architecture Diagram

> Architecture diagram will be added here.

![Architecture Diagram](docs/architecture-diagram.png)

---

## Technologies Used

| Technology | Purpose |
|------------|----------|
| Python Flask | Web Application |
| Docker | Containerization |
| Amazon ECR | Container Registry |
| Amazon ECS Fargate | Container Hosting |
| Application Load Balancer | Traffic Distribution |
| Terraform | Infrastructure as Code |
| GitHub Actions | CI/CD |
| AWS IAM | Security & Permissions |

---

## Repository Structure

```text
ecs-fargate-flask-app
│
├── app/
│   ├── app.py
│   ├── requirements.txt
│   ├── Dockerfile
│   └── .dockerignore
│
├── terraform/
│   ├── provider.tf
│   ├── backend.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── main.tf
│
├── .github/
│   └── workflows/
│       └── app-pipeline.yml
│
├── screenshots/
│
├── docs/
│   └── architecture-diagram.png
│
└── README.md
```

---

## Phase 1 - Flask Application Development

A simple Python Flask application was created as the foundation of the project.

Features:

- Flask web server
- Root endpoint
- Health endpoint
- JSON responses

Example endpoint:

```bash
GET /health
```

Response:

```json
{
  "status": "ok"
}
```

---

## Phase 2 - Docker Containerization

The application was containerized using Docker.

Tasks completed:

- Created Dockerfile
- Created requirements.txt
- Built Docker image
- Tested locally
- Verified application functionality

Commands used:

```bash
docker build -t ecs-flask-app .
docker run -p 5000:5000 ecs-flask-app
```

---

## Phase 3 - Amazon ECR

Amazon Elastic Container Registry (ECR) was used to store Docker images.

Tasks completed:

- Created ECR repository
- Authenticated Docker to ECR
- Tagged Docker image
- Pushed image to ECR

Benefits:

- Secure image storage
- Image versioning
- ECS integration

---

## Phase 4 - Terraform Infrastructure

Terraform was used to provision AWS resources.

Resources managed:

- ECS Cluster
- ECS Service
- Task Definition
- IAM Roles
- Security Groups
- Application Load Balancer
- Target Groups

Benefits:

- Repeatable deployments
- Version-controlled infrastructure
- Automation

---

## Phase 5 - ECS Fargate Deployment

The Flask application was deployed to ECS Fargate.

Components:

- ECS Cluster
- ECS Service
- Task Definition
- Fargate Launch Type

Benefits:

- Serverless container hosting
- High availability
- Automatic task recovery

---

## Phase 6 - Application Load Balancer

An Application Load Balancer was configured to:

- Route traffic to ECS tasks
- Perform health checks
- Provide a public endpoint

---

## Phase 7 - Health Check Validation

The application health endpoint was tested successfully.

Endpoint:

```bash
/health
```

Expected response:

```json
{
  "status": "ok"
}
```

Health checks confirmed that ECS tasks were healthy and available behind the ALB.

---

## Phase 8 - CI/CD Pipeline

GitHub Actions was configured to automate deployments.

Pipeline tasks:

- Checkout repository
- Build Docker image
- Authenticate with ECR
- Push Docker image
- Validate deployment process

Benefits:

- Automated builds
- Consistent deployments
- Reduced manual effort

---

## Security Considerations

Security controls implemented:

- IAM Roles
- Private ECR Repository
- Security Groups
- Least Privilege Access
- Infrastructure as Code

Future improvements:

- AWS Secrets Manager
- AWS WAF
- HTTPS with ACM
- Route53 Custom Domain

---

## Troubleshooting & Challenges

### Terraform Deployment Issues

Resolved Terraform configuration and deployment errors during infrastructure provisioning.

### ECS Health Check Issues

Validated Flask routes and ALB target group health checks.

### GitHub Authentication Issues

Resolved GitHub Personal Access Token permissions for workflow updates.

---

## Screenshots

### Docker Build

_Add screenshot here_

### Amazon ECR

_Add screenshot here_

### ECS Cluster

_Add screenshot here_

### ECS Service

_Add screenshot here_

### Application Load Balancer

_Add screenshot here_

### Health Check Validation

_Add screenshot here_

### GitHub Actions Pipeline

_Add screenshot here_

---

## Lessons Learned

Through this project I gained hands-on experience with:

- Docker containerization
- ECS Fargate deployments
- Terraform Infrastructure as Code
- AWS networking concepts
- CI/CD automation
- Cloud troubleshooting

---

## Future Improvements

Planned enhancements:

- HTTPS using ACM
- Route53 custom domain
- ECS Auto Scaling
- Blue/Green Deployments
- CloudWatch Monitoring
- Secrets Manager Integration
- Multi-environment deployments (Dev, Test, Prod)

---
