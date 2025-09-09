# Production Environment Configuration

environment = "prod"
aws_region  = "us-east-1"

# Project settings
project_name = "aws-sa-labs"
owner        = "aws-sa-student"
cost_center  = "training-prod"

# Common tags for all resources in prod
common_tags = {
  Environment = "prod"
  Purpose     = "training"
  AutoShutdown = "false"
  BackupRequired = "true"
}

# Availability zones for prod environment
availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

# Feature flags for prod
enable_monitoring = true
enable_logging    = true
enable_backup     = true

# VPC Configuration for prod
vpc_config = {
  cidr_block           = "10.2.0.0/16"
  availability_zones   = ["us-east-1a", "us-east-1b", "us-east-1c"]
  public_subnet_cidrs  = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
  private_subnet_cidrs = ["10.2.11.0/24", "10.2.12.0/24", "10.2.13.0/24"]
  enable_nat_gateway   = true
  enable_vpn_gateway   = false
  enable_dns_hostnames = true
  enable_dns_support   = true
}

# EC2 Configuration for prod
ec2_config = {
  instance_type     = "t3.medium"
  min_size         = 2
  max_size         = 10
  desired_capacity = 3
  key_name         = "aws-sa-prod-key"
  monitoring       = true
}

# RDS Configuration for prod
rds_config = {
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.medium"
  allocated_storage = 100
  multi_az         = true
  backup_retention = 30
  skip_final_snapshot = false
}

# S3 Configuration for prod
s3_config = {
  versioning_enabled = true
  lifecycle_enabled  = true
  encryption_enabled = true
}

# Lambda Configuration for prod
lambda_config = {
  runtime     = "python3.11"
  timeout     = 300
  memory_size = 512
}