variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Name prefix for resources"
  type        = string
  default     = "portfolio"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
  default     = "10.12.0.0/16"
}

variable "azs" {
  description = "Availability zones to use"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}


variable "use_localstack" {
  description = "Point the provider at LocalStack instead of real AWS"
  type        = bool
  default     = false
}

variable "localstack_endpoint" {
  description = "LocalStack edge endpoint"
  type        = string
  default     = "http://localhost:4566"
}


variable "enable_eks" {
  description = "Create the EKS cluster"
  type        = bool
  default     = false
}


variable "github_repository" {
  description = "GitHub repository allowed to assume the CI role"
  type        = string
  default     = "omnikus/portfolio-api"
}

variable "enable_ecr" {
  description = "Create ECR repository. Ser false for localstack"
  type        = bool
  default     = true
}