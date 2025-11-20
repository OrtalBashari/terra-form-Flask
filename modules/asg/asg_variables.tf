variable "project_name" {}

variable "ami_id" {
    type = string
    default = "ami-05b1f2b5642f2ad75"
}
variable "instance_type" {
    type = string
    default = "t3.micro"
}
variable "asg_sg_id" {}
variable "subnet_ids" {}
variable "target_group_arn" {}

variable "iam_instance_profile" {
  description = "The IAM instance profile for the EC2 instances"
  type        = string
}
