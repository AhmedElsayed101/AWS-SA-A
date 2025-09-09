# Terraform Backend Configuration
# This will be updated after the backend resources are created

terraform {
  backend "s3" {
    # These values will be updated after running the backend setup
    bucket         = "REPLACE_WITH_BUCKET_NAME"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "aws-sa-terraform-locks"
    encrypt        = true
  }
}

# Alternative backend configuration with workspace support
# Uncomment and use this after backend is created
# terraform {
#   backend "s3" {
#     bucket         = "REPLACE_WITH_BUCKET_NAME"
#     key            = "${terraform.workspace}/terraform.tfstate"
#     region         = "us-east-1"
#     dynamodb_table = "aws-sa-terraform-locks"
#     encrypt        = true
#   }
# }