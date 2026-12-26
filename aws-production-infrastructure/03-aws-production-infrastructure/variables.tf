variable "aws_region" { type = string; default = "ap-south-1" }
variable "project_name" { type = string; default = "three-tier-reference" }
variable "environment" { type = string; default = "dev" }
variable "vpc_cidr" { type = string; default = "10.20.0.0/16" }
variable "public_subnet_cidrs" { type = list(string); default = ["10.20.1.0/24", "10.20.2.0/24"] }
variable "private_subnet_cidrs" { type = list(string); default = ["10.20.11.0/24", "10.20.12.0/24"] }
variable "instance_type" { type = string; default = "t3.micro" }
variable "ami_id" { type = string; description = "A valid Amazon Linux AMI ID for the selected region." }
variable "ssh_ingress_cidr" { type = string; default = "127.0.0.1/32"; description = "Restrict SSH; default denies external access." }
