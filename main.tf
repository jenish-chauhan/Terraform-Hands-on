provider "aws" {
    region = "us-east-1"
  
}
module "vpc" {
  source = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  subnet1_cidr = "10.0.1.0/24"
    subnet2_cidr = "10.0.2.0/24"
}

module "internetgateway" {
  source = "./modules/internetgateway"
  vpc_id = module.vpc.vpc_id
  
}

module "route_table" {
  source = "./modules/rout_table"
  vpc_id = module.vpc.vpc_id
  my_igw = module.internetgateway.igw_id
  subnet_ids = module.vpc.subnet_ids
  
}
module "ec2_instance" {
  source = "./modules/ec2_instance"
  subnet1_id = module.vpc.subnet_ids[0]
  subnet2_id = module.vpc.subnet_ids[1]
  sg_id = module.vpc.sg_id
}

module "alb" {
  source = "./modules/alb"
  vpc_id = module.vpc.vpc_id
  subnets = module.vpc.subnet_ids
  sg_id = module.vpc.sg_id
  ec2_ids = [module.ec2_instance.ec2_1_id, module.ec2_instance.ec2_2_id]
  
}