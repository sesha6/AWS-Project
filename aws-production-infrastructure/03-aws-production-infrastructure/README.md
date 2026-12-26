# AWS Production Infrastructure Automation

A Terraform reference implementation for a segmented AWS environment.

## Architecture
Internet -> Application Load Balancer (public subnets) -> Auto Scaling EC2 instances (private subnets).
The VPC spans two Availability Zones. An S3 bucket is used for Terraform state storage when configured.

## Repository layout
- `main.tf`: VPC, subnets, routes, security groups, ALB, launch template and Auto Scaling Group.
- `variables.tf`: configurable inputs.
- `outputs.tf`: useful resource outputs.
- `terraform.tfvars.example`: sample non-secret values.
- `backend.s3.example.tf`: example remote-state backend (configure bucket and DynamoDB lock table before use).

## Important
This is a learning/reference project, not a deployed production environment. Review costs, IAM permissions, CIDR ranges, AMI IDs and security rules before applying. Do not commit credentials or real `.tfvars` files.

## Use
1. Install Terraform and configure AWS credentials with least privilege.
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and set a valid AMI ID for your region.
3. Run `terraform init`, `terraform fmt -recursive`, `terraform validate`, `terraform plan`.
4. Only run `terraform apply` after reviewing the plan and expected charges.
5. Run `terraform destroy` when finished.
