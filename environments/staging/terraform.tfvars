# Staging Environment Configuration

environment = "staging"
aws_region  = "us-east-1"

# Project settings
project_name = "aws-sa-labs"
owner        = "aws-sa-student"
cost_center  = "training-staging"

# Common tags for all resources in staging
common_tags = {
  Environment = "staging"
  Purpose     = "training"
  AutoShutdown = "false"
}

# Availability zones for staging environment
availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

# Feature flags for staging
enable_monitoring = true
enable_logging    = true
enable_backup     = true

# VPC Configuration for staging
vpc_config = {
  cidr_block           = "10.1.0.0/16"
  availability_zones   = ["us-east-1a", "us-east-1b", "us-east-1c"]
  public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
  private_subnet_cidrs = ["10.1.11.0/24", "10.1.12.0/24", "10.1.13.0/24"]
  enable_nat_gateway   = true
  enable_vpn_gateway   = false
  enable_dns_hostnames = true
  enable_dns_support   = true
}

# EC2 Configuration for staging
ec2_config = {
  instance_type     = "t3.small"
  min_size         = 1
  max_size         = 5
  desired_capacity = 2
  key_name         = "aws-sa-staging-key"
  monitoring       = true
}

# RDS Configuration for staging
rds_config = {
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.small"
  allocated_storage = 50
  multi_az         = false
  backup_retention = 7
  skip_final_snapshot = false
}

# S3 Configuration for staging
s3_config = {
  versioning_enabled = true
  lifecycle_enabled  = true
  encryption_enabled = true
}

# Lambda Configuration for staging
lambda_config = {
  runtime     = "python3.11"
  timeout     = 60
  memory_size = 256
}