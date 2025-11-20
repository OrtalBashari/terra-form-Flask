resource "aws_lb" "alb" {
    name = "${var.project_name}-alb"
    internal = false
    load_balancer_type = "application"
    security_groups = [var.alb_sg_id]
    subnets = var.public_subnets

    enable_deletion_protection = false

    tags = {
    Name = "${var.project_name}-alb"
  }

}


resource "aws_lb_target_group" "alb_tg" {
    name = "${var.project_name}-tg"
    port = 80
    protocol = "HTTP"
    vpc_id = var.vpc_id
    target_type = "instance"

    health_check {
      interval = 30
      path = "/"
      timeout = 10
      healthy_threshold = 5
      unhealthy_threshold = 2
      matcher = "200-399"
    }

    tags = {
    Name = "${var.project_name}-tg"
  }
  
}


resource "aws_lb_listener" "http_listener" {
  load_balancer_arn = aws_lb.alb.arn
  port = 80
  protocol = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.alb_tg.arn
  }
}