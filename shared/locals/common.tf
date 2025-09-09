# Common Local Values
# These local values are computed and reused across configurations

locals {
  # Common tags that will be merged with resource-specific tags
  common_tags = merge(
    var.common_tags,
    {
      Project     = var.project_name
      Environment = var.environment
      Owner       = var.owner
      CostCenter  = var.cost_center
      ManagedBy   = "Terraform"
      Course      = "SAA-C03"
      CreatedDate = formatdate("YYYY-MM-DD", timestamp())
    }
  )
  
  # Naming convention
  name_prefix = "${var.project_name}-${var.environment}"
  
  # Region-specific settings
  region_settings = {
    us-east-1 = {
      availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]
      ami_owner         = "amazon"
    }
    us-west-2 = {
      availability_zones = ["us-west-2a", "us-west-2b", "us-west-2c"]
      ami_owner         = "amazon"
    }
    eu-west-1 = {
      availability_zones = ["eu-west-1a", "eu-west-1b", "eu-west-1c"]
      ami_owner         = "amazon"
    }
  }
  
  # Current region settings
  current_region = local.region_settings[var.aws_region]
  
  # Environment-specific settings
  environment_config = {
    dev = {
      instance_types = ["t3.micro", "t3.small"]
      max_instances  = 3
      backup_retention = 7
    }
    staging = {
      instance_types = ["t3.small", "t3.medium"]
      max_instances  = 5
      backup_retention = 14
    }
    prod = {
      instance_types = ["t3.medium", "t3.large", "m5.large"]
      max_instances  = 10
      backup_retention = 30
    }
  }
  
  # Current environment config
  current_env_config = local.environment_config[var.environment]
}