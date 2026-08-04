# AWS Terraform Deployment Assignment

## Objective

Deploy Flask and Express applications using Terraform on AWS.

The assignment consists of three parts:

- Part 1 – Single EC2 Deployment
- Part 2 – Multi EC2 Deployment
- Part 3 – Docker + ECR + ECS + ALB Deployment

---

# Tech Stack

- AWS EC2
- AWS VPC
- AWS ECS (Fargate)
- AWS ECR
- AWS ALB
- Terraform
- Docker
- Python Flask
- Node.js Express

---

# Part 1

## Infrastructure

- EC2
- Security Group
- VPC
- Public Subnet

## Deployment

Terraform commands

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Application

- Flask Backend
- Express Frontend

---

# Part 2

Infrastructure

- Backend EC2
- Frontend EC2

Communication

Frontend

↓

Private IP

↓

Backend

Terraform Commands

```bash
terraform init
terraform plan
terraform apply
```

---

# Part 3

Infrastructure

- VPC
- ECR
- ECS Cluster
- ECS Services
- Application Load Balancer

Deployment Steps

1. Build Docker Images

```bash
docker build -t flask-backend ./backend
docker build -t express-frontend ./frontend
```

2. Push Images to ECR

```bash
docker push <backend-image>
docker push <frontend-image>
```

3. Deploy Infrastructure

```bash
terraform init
terraform plan
terraform apply
```

---

# Outputs

Terraform Outputs

- ALB DNS
- ECS Cluster
- ECR Repository URLs

---

# Result

Successfully deployed:

- Flask Backend
- Express Frontend// webhook test Tue Aug  4 17:20:41 IST 2026
// webhook test Tue Aug  4 17:28:39 IST 2026
