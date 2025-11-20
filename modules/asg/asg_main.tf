resource "aws_launch_template" "template_asg" {
    name_prefix = "${var.project_name}-lt-"
    image_id = var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [var.asg_sg_id]
    iam_instance_profile {
      name = var.iam_instance_profile
    }

    key_name = aws_key_pair.terra_key.key_name
    

    user_data = base64encode(file("${path.module}/setup.sh"))


    lifecycle {
      create_before_destroy = true
    }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${var.project_name}-instance"
    }
  }
  
}

resource "aws_key_pair" "terra_key" {
  key_name = "terra_form"
  public_key = file("C:/Users/אורטל/.ssh/terra_form.pub")  

}

resource "aws_autoscaling_group" "ec2_asg" {
    name = "${var.project_name}-asg"
    desired_capacity = 2
    min_size = 1
    max_size = 3
    

    vpc_zone_identifier = var.subnet_ids
    target_group_arns = [var.target_group_arn]


    launch_template {
      id = aws_launch_template.template_asg.id
      version = aws_launch_template.template_asg.latest_version
      
    }


    

    health_check_type = "EC2"

    
       instance_refresh {
      strategy = "Rolling"
      preferences {
        min_healthy_percentage = 100
        instance_warmup       = 60
      }
    }

    tag {
      key = "Name"
      value = "${var.project_name}-asg-instance"
      propagate_at_launch = true 
      

    }

  
}