# ------- The name of the project ------
variable "project_name" {
  description = "Name of the project"
  default     = "my-terraform-project"
}

variable "region" {
    type = string
    default = "us-east-1"
}




# ---------------- VPC ----------------
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
}

variable "public_subnet_cidrs" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
}

variable "availability_zones" {
  description = "List of availability zones for subnets"
  type        = list(string)
}

# ---------------- Security Groups ----------------
variable "alb_sg_id" {
  description = "Security Group ID for the ALB"
  type        = string
}

variable "asg_sg_id" {
  description = "Security Group ID for the ASG"
  type        = string
}


# ---------------- ASG / EC2 ----------------
variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type = string
}

variable "subnet_ids" {
  description = "List of subnet IDs to launch EC2 instances in"
  type        = list(string)
}

variable "target_group_arn" {
  description = "Target Group ARN of the ALB for ASG"
  type        = string
}





