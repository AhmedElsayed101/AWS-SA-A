# Lab 01: Foundation & VPC Setup
# This lab creates the foundational networking infrastructure

# Local values for this lab
locals {
  lab_name = "01-foundation"
  common_tags = merge(
    {
      Lab         = local.lab_name
      Description = "Foundation networking lab"
    },
    var.common_tags
  )
}

# VPC Module
module "vpc" {
  source = "../../modules/networking/vpc"
  
  vpc_name               = "${var.project_name}-${var.environment}-${local.lab_name}"
  vpc_cidr              = var.vpc_config.cidr_block
  availability_zones    = var.vpc_config.availability_zones
  public_subnet_cidrs   = var.vpc_config.public_subnet_cidrs
  private_subnet_cidrs  = var.vpc_config.private_subnet_cidrs
  
  enable_nat_gateway    = var.vpc_config.enable_nat_gateway
  enable_dns_hostnames  = var.vpc_config.enable_dns_hostnames
  enable_dns_support    = var.vpc_config.enable_dns_support
  enable_flow_logs      = var.enable_monitoring
  
  common_tags = local.common_tags
}

# Create a simple S3 bucket for lab resources
resource "aws_s3_bucket" "lab_resources" {
  bucket        = "${var.project_name}-${var.environment}-${local.lab_name}-${random_string.suffix.result}"
  force_destroy = true
  
  tags = merge(local.common_tags, {
    Name = "Lab 01 Resources"
    Type = "Lab Storage"
  })
}

resource "aws_s3_bucket_versioning" "lab_resources" {
  bucket = aws_s3_bucket.lab_resources.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Random string for unique naming
resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

# CloudWatch Log Group for VPC Flow Logs (if enabled)
resource "aws_cloudwatch_log_group" "vpc_flow_logs" {
  count = var.enable_monitoring ? 1 : 0
  
  name              = "/aws/vpc/flowlogs/${module.vpc.vpc_id}"
  retention_in_days = 7
  
  tags = merge(local.common_tags, {
    Name = "VPC Flow Logs"
    Type = "Monitoring"
  })
}

# IAM Role for VPC Flow Logs
resource "aws_iam_role" "vpc_flow_logs" {
  count = var.enable_monitoring ? 1 : 0
  
  name = "${var.project_name}-${var.environment}-vpc-flow-logs-role"
  
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "vpc-flow-logs.amazonaws.com"
        }
      }
    ]
  })
  
  tags = local.common_tags
}

resource "aws_iam_role_policy" "vpc_flow_logs" {
  count = var.enable_monitoring ? 1 : 0
  
  name = "vpc-flow-logs-policy"
  role = aws_iam_role.vpc_flow_logs[0].id
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams"
        ]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}