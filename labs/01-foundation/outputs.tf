# Lab 01: Foundation Outputs

# VPC Information
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = module.vpc.vpc_cidr_block
}

# Subnet Information
output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

# Network Information for other labs
output "network_info" {
  description = "Network information for use by other labs"
  value       = module.vpc.network_info
}

# Lab Resources
output "lab_bucket_name" {
  description = "Name of the lab resources bucket"
  value       = aws_s3_bucket.lab_resources.bucket
}

output "lab_bucket_arn" {
  description = "ARN of the lab resources bucket"
  value       = aws_s3_bucket.lab_resources.arn
}

# Monitoring Resources
output "flow_logs_log_group" {
  description = "CloudWatch Log Group for VPC Flow Logs"
  value       = var.enable_monitoring ? aws_cloudwatch_log_group.vpc_flow_logs[0].name : null
}

# Lab Summary
output "lab_summary" {
  description = "Summary of resources created in this lab"
  value = {
    vpc_id              = module.vpc.vpc_id
    public_subnets      = length(module.vpc.public_subnet_ids)
    private_subnets     = length(module.vpc.private_subnet_ids)
    availability_zones  = length(var.vpc_config.availability_zones)
    nat_gateways        = var.vpc_config.enable_nat_gateway ? length(module.vpc.nat_gateway_ids) : 0
    monitoring_enabled  = var.enable_monitoring
  }
}