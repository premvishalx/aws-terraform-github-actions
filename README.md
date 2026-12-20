# AWS Infrastructure Automation Using Terraform & GitHub Actions

## Project Overview

This project focuses on automating AWS infrastructure provisioning using Terraform and GitHub Actions, implementing Infrastructure as Code (IaC), reusable Terraform modules, secure remote state management, and automated CI/CD deployment with manual approval.

## Project Objectives

- Provision AWS infrastructure using Terraform.
- Implement reusable networking and compute modules.
- Configure remote state management and state locking.
- Automate infrastructure deployment using GitHub Actions.
- Implement manual approval before Terraform Apply.
- Follow AWS security and least-privilege practices.
- Deploy and validate a web server accessible through an Elastic IP.

## Tools and Technologies

- Amazon Web Services (AWS)
- Terraform
- GitHub
- GitHub Actions
- Git
- Visual Studio Code
- Nginx

## AWS Resources

- Virtual Private Cloud (VPC)
- Two Public Subnets
- Internet Gateway
- Route Table and Associations
- Security Group
- EC2 Instance
- Elastic IP
- S3 Bucket
- IAM Role and Instance Profile

## CI/CD Workflow

```text
GitHub Push
    ↓
GitHub Actions
    ↓
Terraform Format
    ↓
Terraform Init
    ↓
Terraform Validate
    ↓
Terraform Plan
    ↓
Upload Plan Artifact
    ↓
Manual Approval
    ↓
Terraform Apply
    ↓
Terraform Outputs
    ↓
Infrastructure Validation
```

## Project Status

🚧 Under Development