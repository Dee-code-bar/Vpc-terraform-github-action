module "vpc" {
  source = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  subnet_cidr = [ "10.0.1.0/24", "10.0.2.0/24" ]
}

module "sg" {
    source = "./modules/sg"
    vpc_id = module.vpc.vpc_id
  
}

module "ec2" {
    source = "./modules/ec2"
    sg_id = module.sg.sg_id
    subnets = module.vpc.subnet_ids
}

module "alb" {
    source = "./modules/alb"
    sg-id = module.sg.sg_id
    subnets = module.vpc.subnet_ids
    vpc_id = module.vpc.vpc_id
    instances = module.ec2.instances
}