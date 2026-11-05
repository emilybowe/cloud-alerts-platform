variable "aws_region" {
  type = string
  description = "AWS region for all resources"
  default = "eu-north-1"
}

variable "project_name" {
  type = string
  description = "Short name used for resource naming"
  default = "cloud-alerts-platform"
}