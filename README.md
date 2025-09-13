# Strapi on AWS with Terraform

This project demonstrates how to deploy a Strapi CMS on AWS using Docker and Terraform.

## Structure
- `strapi/` → Dockerfile for Strapi
- `terraform/` → Terraform IaC for AWS resources (ECR, S3)
- `.github/workflows/` → GitHub Actions CI/CD workflow

## How it works
1. Terraform provisions AWS infrastructure (ECR + S3).
2. GitHub Actions builds and pushes the Strapi Docker image to ECR.
3. Strapi can be deployed to ECS Fargate or EC2 (future step).

## Skills Shown
- **DevOps**: Infrastructure as Code (Terraform), Docker, AWS, CI/CD (GitHub Actions).
- **Cloud**: AWS ECR, S3.
- **Automation**: Workflow pipelines for container builds.

This repo is for learning/demo purposes and can be extended to full deployment.
