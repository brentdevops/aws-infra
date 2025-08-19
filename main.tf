terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws    = { source = "hashicorp/aws", version = ">= 5.0" }
    random = { source = "hashicorp/random", version = ">= 3.5" }
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

# Unique suffix so bucket name doesn't collide globally
resource "random_id" "suffix" {
  byte_length = 3
}

resource "aws_s3_bucket" "logs" {
  bucket        = "${var.project}-${random_id.suffix.hex}"
  force_destroy = true
  tags = {
    Project     = var.project
    Environment = "dev"
    Owner       = "brent"
  }
}
