# Shared Provider Configuration
# This file contains the provider configuration that will be used across all environments

terraform {
  required_version = ">= 1.6"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.4"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.4"
    }
    template = {
      source  = "hashicorp/template"
      version = "~> 2.2"
    }
  }
}

provider "aws" {
  region = var.aws_region
  
  default_tags {
    tags = {
      Project     = "AWS-Solutions-Architect-Labs"
      Environment = var.environment
      ManagedBy   = "Terraform"
      Course      = "SAA-C03"
      Workspace   = terraform.workspace
    }
  }
}