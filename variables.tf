variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile name from ~/.aws/config"
  type        = string
  default     = "default"
}

variable "project" {
  description = "Project tag + bucket prefix"
  type        = string
  default     = "aws-infra"
}
