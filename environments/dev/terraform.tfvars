# Development Environment Configuration

environment = "dev"
aws_region  = "us-east-1"

# Project settings
project_name = "aws-sa-labs"
owner        = "aws-sa-student"
cost_center  = "training-dev"

# Common tags for all resources in dev
common_tags = {
  Environment = "dev"
  Purpose     = "training"
  AutoShutdown = "true"
}

# Availability zones for dev environment
availability_zones = ["us-east-1a", "us-east-1b"]

# Feature flags for dev
enable_monitoring = true
enable_logging    = true
enable_backup     = false  # Disabled in dev to save costs

# VPC Configuration for dev
vpc_config = {
  cidr_block           = "10.0.0.0/16"
  availability_zones   = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
  enable_nat_gateway   = false  # Disabled in dev to save costs
  enable_vpn_gateway   = false
  enable_dns_hostnames = true
  enable_dns_support   = true
}

# EC2 Configuration for dev
ec2_config = {
  instance_type     = "t3.micro"
  min_size         = 1
  max_size         = 3
  desired_capacity = 1
  key_name         = "aws-sa-dev-key"
  monitoring       = false  # Disabled in dev
}

# RDS Configuration for dev
rds_config = {
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.micro"
  allocated_storage = 20
  multi_az         = false  # Disabled in dev
  backup_retention = 1
  skip_final_snapshot = true
}

# S3 Configuration for dev
s3_config = {
  versioning_enabled = true
  lifecycle_enabled  = false
  encryption_enabled = true
}

# Lambda Configuration for dev
lambda_config = {
  runtime     = "python3.11"
  timeout     = 30
  memory_size = 128
}