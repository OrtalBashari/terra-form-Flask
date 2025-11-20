module "vpc" {
  source = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24"]
  
  
  availability_zones = [ "us-east-1a", "us-east-1b" ]
  project_name = "terraform-project"
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
  project_name = "terraform-project"
  
}

module "alb" {
  source = "./modules/alb"
  alb_sg_id = module.security.alb_sg_id
  vpc_id = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnet_ids
  project_name = "terraform-project"

  
}

module "asg" {
  source = "./modules/asg"
  subnet_ids = module.vpc.public_subnet_ids
  asg_sg_id = module.security.asg_sg_id
  target_group_arn = module.alb.alb_tg_arn
  project_name = "terraform-project"
  ami_id = "ami-05b1f2b5642f2ad75"
  instance_type = "t2.micro"
  iam_instance_profile = module.iam.instance_profile_name


  
}

module "iam" {
  source = "./modules/iam"
}