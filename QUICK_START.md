# 🚀 Quick Start Guide

## 📋 Prerequisites Check

```bash
# Check AWS CLI
aws --version
aws sts get-caller-identity

# Check Terraform
terraform version  # Should be >= 1.6

# Check current directory
pwd  # Should be in aws-sa-terraform-labs/
```

## ⚡ One-Command Setup

```bash
./00-setup/setup.sh
```
This script will:
- ✅ Verify prerequisites
- ✅ Create S3 bucket and DynamoDB table for state
- ✅ Update backend configuration
- ✅ Initialize Lab 01

## 🧪 Deploy Your First Lab

```bash
# Navigate to Lab 01
cd labs/01-foundation

# Plan the deployment (dev environment)
terraform plan -var-file=../../environments/dev/terraform.tfvars

# Deploy the infrastructure
terraform apply -var-file=../../environments/dev/terraform.tfvars

# View outputs
terraform output
```

## 🌍 Switch Environments

```bash
# Development (cost-optimized)
terraform apply -var-file=../../environments/dev/terraform.tfvars

# Staging (production-like)
terraform apply -var-file=../../environments/staging/terraform.tfvars

# Production (high availability)
terraform apply -var-file=../../environments/prod/terraform.tfvars
```

## 🔧 Common Commands

### View Resources
```bash
terraform state list
terraform show
terraform output
```

### Manage Infrastructure
```bash
terraform plan     # Preview changes
terraform apply    # Apply changes
terraform destroy  # Remove all resources
terraform refresh  # Update state with actual resources
```

### Workspace Management
```bash
terraform workspace list
terraform workspace select dev
terraform workspace new staging
```

## 📊 What Gets Created in Lab 01

- ✅ VPC with public and private subnets
- ✅ Internet Gateway and NAT Gateway
- ✅ Route tables and associations
- ✅ S3 bucket for lab resources
- ✅ CloudWatch logs (if monitoring enabled)
- ✅ VPC Flow Logs with IAM role

## 💰 Cost Estimation

| Environment | Monthly Cost | Instance Types |
|-------------|--------------|----------------|
| Dev         | $20-30       | t3.micro       |
| Staging     | $50-80       | t3.small       |
| Prod        | $100-150     | t3.medium+     |

## 🚨 Cleanup Commands

```bash
# Destroy specific lab
cd labs/01-foundation
terraform destroy -var-file=../../environments/dev/terraform.tfvars

# Cleanup backend (WARNING: This removes state storage)
cd 00-setup/terraform-backend
terraform destroy
```

## 🔍 Troubleshooting

### Backend Issues
```bash
# Re-run setup if backend fails
./00-setup/setup.sh

# Manual backend initialization
cd 00-setup/terraform-backend
terraform init
terraform apply
```

### Permission Issues
```bash
# Check AWS credentials
aws sts get-caller-identity

# Reconfigure if needed
aws configure
```

### State Issues
```bash
# Refresh state
terraform refresh

# Import existing resources (if needed)
terraform import aws_vpc.main vpc-xxxxxxxxx
```

## 📚 Next Steps

1. **Complete Lab 01** - Foundation networking
2. **Review outputs** - Understanding what was created
3. **Explore modules** - Check `modules/networking/vpc/`
4. **Plan Lab 02** - EC2 and compute resources
5. **Study costs** - Monitor AWS billing dashboard

## 🎯 Success Checklist

- [ ] Setup script completed successfully
- [ ] Lab 01 deployed without errors
- [ ] All outputs displaying correctly
- [ ] AWS console shows created resources
- [ ] No unexpected costs in billing
- [ ] Documentation reviewed

## 📞 Getting Help

- **Documentation**: `CLAUDE.md` (comprehensive plan)
- **Module docs**: `modules/*/README.md`
- **AWS docs**: https://docs.aws.amazon.com/
- **Terraform docs**: https://registry.terraform.io/providers/hashicorp/aws/

---

**🎉 You're ready to start your AWS Solutions Architect journey!**