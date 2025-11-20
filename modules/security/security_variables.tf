variable "project_name" {
  description = "Project name prefix for SGs"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where SGs will be created"
  type        = string
}