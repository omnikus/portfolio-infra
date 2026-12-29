provider "aws" {
  region = var.region

  access_key                  = var.use_localstack ? "example" : null
  secret_key                  = var.use_localstack ? "example" : null
  skip_credentials_validation = var.use_localstack
  skip_metadata_api_check     = var.use_localstack
  skip_requesting_account_id  = var.use_localstack
  s3_use_path_style           = var.use_localstack

  endpoints {
    ec2 = var.use_localstack ? var.localstack_endpoint : null
    ecr = var.use_localstack ? var.localstack_endpoint : null
    eks = var.use_localstack ? var.localstack_endpoint : null
    iam = var.use_localstack ? var.localstack_endpoint : null
    s3  = var.use_localstack ? var.localstack_endpoint : null
    sts = var.use_localstack ? var.localstack_endpoint : null
  }

  default_tags {
    tags = {
      Project   = "portfolio-infra"
      ManagedBy = "terraform"
    }
  }
}