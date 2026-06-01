module "vpc" {
  source = "./modules/vpc"
}

module "ecr" {
  source          = "./modules/ecr"
  repository_name = "ecs-fargate-flask-app"
}

module "alb" {
  source = "./modules/alb"

  project_name = "ecs-fargate-flask-app"

  vpc_id = module.vpc.vpc_id

  public_subnet_ids = [
    module.vpc.public_subnet_a,
    module.vpc.public_subnet_b
  ]

  container_port = 5000
}

module "ecs" {
  source = "./modules/ecs"

  project_name = "ecs-fargate-flask-app"

  vpc_id = module.vpc.vpc_id

  public_subnet_ids = [
    module.vpc.public_subnet_a,
    module.vpc.public_subnet_b
  ]

  alb_security_group_id = module.alb.alb_security_group_id
  target_group_arn      = module.alb.target_group_arn
  container_image       = "${module.ecr.repository_url}:latest"
  container_port        = 5000
}

module "acm" {
  source = "./modules/acm"

  domain_name = "haabne.com"
}