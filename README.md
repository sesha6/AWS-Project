# AWS Production Infrastructure Automation using Terraform

## 📌 Project Overview

This project demonstrates the automation of production-ready AWS infrastructure using **Terraform (Infrastructure as Code)**.

It provisions and manages essential AWS resources using reusable Terraform modules, following security best practices, environment separation, scalability and high availability principles.

The infrastructure is designed to support Dev, Staging and Production environments.

## 🎯 Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Implement modular and reusable Terraform configurations.
- Create secure and scalable AWS networking.
- Configure compute resources and load balancing.
- Implement IAM roles and security groups.
- Separate Dev, Staging and Production environments.
- Maintain infrastructure consistency through Infrastructure as Code.

## 🏗️ AWS Architecture

The project covers the following AWS services:

| AWS Service | Purpose |
|---|---|
| VPC | Isolated network infrastructure |
| Public Subnet | Hosts internet-facing resources |
| Private Subnet | Hosts internal application resources |
| Internet Gateway | Enables internet connectivity |
| NAT Gateway | Provides outbound internet access |
| EC2 | Application compute instances |
| IAM | Access and permission management |
| Security Groups | Network traffic control |
| ALB | Distributes incoming application traffic |
| Auto Scaling | Automatically adjusts EC2 capacity |
| S3 | Object storage and Terraform state storage |
| RDS | Managed relational database |

## 🛠️ Technology Stack

- Cloud Provider: AWS
- Infrastructure as Code: Terraform
- Version Control: Git & GitHub
- Automation: Terraform CLI
- Operating System: Linux
- Configuration Language: HCL

## 📂 Project Structure

```text
aws-production-infrastructure/
│
├── infra/
│   └── terraform/
│       ├── modules/
│       │   ├── networking/
│       │   ├── iam/
│       │   ├── security/
│       │   ├── compute/
│       │   ├── alb/
│       │   ├── autoscaling/
│       │   ├── storage/
│       │   └── database/
│       │
│       ├── environments/
│       │   ├── dev/
│       │   ├── staging/
│       │   └── prod/
│       │
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── providers.tf
│       └── versions.tf
│
├── README.md
└── .gitignore
```

## ⚙️ Prerequisites

Install the following tools before executing the project:

1. AWS Account
2. AWS CLI
3. Terraform CLI
4. Git
5. Linux terminal or VS Code

Verify installations:

```bash
aws --version
terraform --version
git --version
```

Configure AWS credentials:

```bash
aws configure
```

Verify AWS authentication:

```bash
aws sts get-caller-identity
```

## 🚀 Implementation Steps

### Step 1: Clone the Repository

```bash
git clone https://github.com/sesha6/aws-production-infrastructure.git

cd aws-production-infrastructure
```

### Step 2: Navigate to Terraform Directory

```bash
cd infra/terraform
```

### Step 3: Initialize Terraform

```bash
terraform init
```

Downloads the required Terraform providers and initializes the working
