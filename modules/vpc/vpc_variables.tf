variable "project_name" {
  description = "Project name tag prefix"
  type        = string
}

variable "vpc_cidr" {
  type = string
  description = "CIDR block for VPC"
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
    type = list(string)
    description = "List of public subnet CIDRs"
  
}

variable "availability_zones" {
  type = list(string)
  description = "List of availability zones"

}
