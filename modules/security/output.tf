output "alb_sg_id" {
  value = aws_security_group.alb-sg.id
}

output "asg_sg_id" {
  value = aws_security_group.asg-sg.id
}