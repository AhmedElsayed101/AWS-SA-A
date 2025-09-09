# VPC Module

This Terraform module creates a Virtual Private Cloud (VPC) with public and private subnets across multiple Availability Zones.

## Features

- ✅ VPC with configurable CIDR block
- ✅ Public and private subnets across multiple AZs
- ✅ Internet Gateway for public subnet connectivity
- ✅ Optional NAT Gateway for private subnet internet access
- ✅ Route tables and associations
- ✅ DNS support and hostname resolution
- ✅ Optional VPC Flow Logs
- ✅ Default security group with no rules

## Usage

```hcl
module "vpc" {
  source = "../../modules/networking/vpc"
  
  vpc_name               = "my-vpc"
  vpc_cidr              = "10.0.0.0/16"
  availability_zones    = ["us-east-1a", "us-east-1b", "us-east-1c"]
  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnet_cidrs  = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
  
  enable_nat_gateway    = true
  enable_dns_hostnames  = true
  enable_dns_support    = true
  
  common_tags = {
    Environment = "dev"
    Project     = "aws-sa-labs"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| vpc_name | Name of the VPC | `string` | n/a | yes |
| vpc_cidr | CIDR block for the VPC | `string` | `"10.0.0.0/16"` | no |
| availability_zones | List of availability zones | `list(string)` | n/a | yes |
| public_subnet_cidrs | List of CIDR blocks for public subnets | `list(string)` | n/a | yes |
| private_subnet_cidrs | List of CIDR blocks for private subnets | `list(string)` | n/a | yes |
| enable_nat_gateway | Enable NAT Gateway for private subnets | `bool` | `true` | no |
| enable_dns_hostnames | Enable DNS hostnames in the VPC | `bool` | `true` | no |
| enable_dns_support | Enable DNS support in the VPC | `bool` | `true` | no |
| enable_flow_logs | Enable VPC Flow Logs | `bool` | `false` | no |
| common_tags | Common tags to apply to all resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | ID of the VPC |
| vpc_cidr_block | CIDR block of the VPC |
| public_subnet_ids | List of public subnet IDs |
| private_subnet_ids | List of private subnet IDs |
| internet_gateway_id | ID of the Internet Gateway |
| nat_gateway_ids | List of NAT Gateway IDs |
| network_info | Complete network information for other modules |

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                              VPC                                │
│                         10.0.0.0/16                            │
├─────────────────────────────────────────────────────────────────┤
│  AZ-1a          │  AZ-1b          │  AZ-1c                     │
│  ┌─────────────┐│  ┌─────────────┐│  ┌─────────────┐          │
│  │Public Subnet││  │Public Subnet││  │Public Subnet│          │
│  │10.0.1.0/24  ││  │10.0.2.0/24  ││  │10.0.3.0/24  │          │
│  │    IGW      ││  │    IGW      ││  │    IGW      │          │
│  └─────────────┘│  └─────────────┘│  └─────────────┘          │
│  ┌─────────────┐│  ┌─────────────┐│  ┌─────────────┐          │
│  │Private Subnet│  │Private Subnet│  │Private Subnet│          │
│  │10.0.11.0/24 ││  │10.0.12.0/24 ││  │10.0.13.0/24 │          │
│  │    NAT      ││  │    NAT      ││  │    NAT      │          │
│  └─────────────┘│  └─────────────┘│  └─────────────┘          │
└─────────────────────────────────────────────────────────────────┘
```

## Best Practices

1. **CIDR Planning**: Use non-overlapping CIDR blocks for different environments
2. **Multi-AZ**: Always use at least 2 AZs for high availability
3. **NAT Gateway**: Enable for private subnets that need internet access
4. **Tagging**: Use consistent tagging for resource management
5. **Security**: Default security group has no rules by design