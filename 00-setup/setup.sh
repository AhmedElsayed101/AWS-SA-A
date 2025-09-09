#!/bin/bash

# AWS Solutions Architect Labs - Setup Script
# This script initializes the Terraform backend and sets up the infrastructure

set -e  # Exit on any error

echo "🚀 AWS Solutions Architect Labs - Setup Script"
echo "=============================================="

# Check prerequisites
echo "📋 Checking prerequisites..."

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "❌ AWS CLI is not installed. Please install it first."
    exit 1
fi

# Check if Terraform is installed
if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform is not installed. Please install it first."
    exit 1
fi

# Check AWS credentials
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS credentials not configured. Please run 'aws configure' first."
    exit 1
fi

echo "✅ Prerequisites check passed"

# Get current AWS account and region
AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
AWS_REGION=$(aws configure get region || echo "us-east-1")

echo "📍 AWS Account: $AWS_ACCOUNT_ID"
echo "📍 AWS Region: $AWS_REGION"

# Step 1: Initialize and deploy the Terraform backend
echo ""
echo "🏗️  Step 1: Setting up Terraform backend..."
cd 00-setup/terraform-backend

echo "Initializing Terraform..."
terraform init

echo "Planning backend infrastructure..."
terraform plan -var="aws_region=$AWS_REGION"

echo "Do you want to create the backend infrastructure? (y/n)"
read -r response
if [[ $response == "y" || $response == "Y" ]]; then
    echo "Creating backend infrastructure..."
    terraform apply -auto-approve -var="aws_region=$AWS_REGION"
    
    # Get the bucket name from terraform output
    BUCKET_NAME=$(terraform output -raw s3_bucket_name)
    echo "✅ Backend infrastructure created successfully!"
    echo "📦 S3 Bucket: $BUCKET_NAME"
    echo "🔒 DynamoDB Table: aws-sa-terraform-locks"
else
    echo "❌ Backend setup cancelled"
    exit 1
fi

# Step 2: Update backend configuration in shared files
echo ""
echo "🔧 Step 2: Updating backend configuration..."
cd ../..

# Update the backend.tf file with the actual bucket name
sed -i "s/REPLACE_WITH_BUCKET_NAME/$BUCKET_NAME/g" shared/backend.tf

echo "✅ Backend configuration updated"

# Step 3: Initialize Lab 01
echo ""
echo "🧪 Step 3: Initializing Lab 01 - Foundation..."
cd labs/01-foundation

# Copy the updated backend configuration
cp ../../shared/backend.tf .

echo "Initializing Lab 01..."
terraform init

echo "✅ Lab 01 initialized successfully!"

echo ""
echo "🎉 Setup Complete!"
echo "================"
echo "Next steps:"
echo "1. Review the environment configurations in environments/"
echo "2. Deploy Lab 01 with: cd labs/01-foundation && terraform plan -var-file=../../environments/dev/terraform.tfvars"
echo "3. Apply with: terraform apply -var-file=../../environments/dev/terraform.tfvars"
echo ""
echo "📚 Documentation:"
echo "- Main plan: CLAUDE.md"
echo "- Module docs: modules/*/README.md"
echo ""
echo "🔥 Happy learning with AWS Solutions Architect labs!"