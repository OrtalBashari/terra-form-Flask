resource "aws_security_group" "alb-sg" {
  name = "${var.project_name}"
  vpc_id = var.vpc_id



  ingress {
    description = "Allow HTTP from anywhere"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  
  }

  ingress {
    description = "Allow SSH for admin"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

    tags = {
    Name = "${var.project_name}-alb-sg"
  }

}

resource "aws_security_group" "asg-sg" {
  name = "${var.project_name}-asg-sg"
  vpc_id = var.vpc_id
  description = "Allow HTTP from ALB only"


  ingress {
    to_port = 80
    from_port = 80
    protocol = "tcp"
    security_groups = [aws_security_group.alb-sg.id]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]

  }
  
   tags = {
    Name = "${var.project_name}-asg-sg"
  }
}