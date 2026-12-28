variable "aws_region" {
  type        = string
  description = "AWS region"
}

variable "availability_zone" {
  type        = string
  description = "Subnet AZ"
}

variable "ami_id" {
  type        = string
  description = "Amazon Linux 2023 x86-64 AMI ID"
}

variable "vpc_cidr_block" {
  type        = string
  description = "VPC CIDR"
  validation {
    condition     = can(cidrhost(var.vpc_cidr_block, 0))
    error_message = "Invalid VPC CIDR."
  }
}

variable "subnet_cidr_block" {
  type        = string
  description = "Subnet CIDR"
  validation {
    condition     = can(cidrhost(var.subnet_cidr_block, 0))
    error_message = "Invalid subnet CIDR."
  }
}

variable "env_prefix" {
  type        = string
  description = "Environment prefix"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "public_key" {
  type        = string
  description = "Path to SSH public key"
}

variable "backend_servers" {
  type        = list(object({ name = string, suffix = string, script_path = string }))
  description = "Apache backends"
  validation {
    condition     = length(var.backend_servers) == 3 && toset([for s in var.backend_servers : s.name]) == toset(["web-1", "web-2", "web-3"])
    error_message = "Must include web-1, web-2, web-3."
  }
}
