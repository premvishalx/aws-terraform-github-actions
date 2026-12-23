module "networking" {
  source = "./modules/networking"

  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
}

module "compute" {
  source = "./modules/compute"

  environment          = var.environment
  vpc_id               = module.networking.vpc_id
  subnet_id            = module.networking.public_subnet_ids[0]
  instance_type        = var.instance_type
  ami_id               = var.ami_id
  iam_instance_profile = aws_iam_instance_profile.ec2.name

  depends_on = [module.networking]
}

