# Variables for Terraform Backend Setup

variable "aws_region" {
  description = "AWS region for backend resources"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "backend"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "aws-sa-labs"
}