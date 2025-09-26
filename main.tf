data "aws_availability_zones" "azs" {}

locals {
  common_tags = merge(var.tags, {
    Project     = "ecs-sc-demo"
    Environment = var.environment
    Terraform   = "true"
    Owner       = var.owner
    CreatedBy   = "Terraform"
  })
}

# VPC Module
module "vpc" {
  source             = "./modules/vpc"
  availability_zones = data.aws_availability_zones.azs.names
  vpc_cidr           = var.vpc_cidr
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  tags               = local.common_tags
}

# IAM Module
module "iam" {
  source = "./modules/iam"
  tags   = local.common_tags
}

# ECS Cluster Module
module "ecs_cluster" {
  source            = "./modules/ecs_cluster"
  service_namespace = var.service_namespace
  tags              = local.common_tags
}

# ALB Module
module "alb" {
  source = "./modules/alb"

  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnet_ids
  alb_sg_id      = module.vpc.alb_sg_id
  tags           = local.common_tags
}

# Autoscaling Module
module "asg" {
  source = "./modules/asg"

  ecs_cluster_name          = module.ecs_cluster.cluster_name
  public_subnets            = module.vpc.public_subnet_ids
  instance_sg_id            = module.vpc.frontend_sg_id
  ecs_instance_profile_name = module.iam.ecs_instance_profile_name
  tags                      = local.common_tags

  ec2_instance_type = var.ec2_instance_type
  asg_min           = var.asg_min
  asg_max           = var.asg_max
  asg_desired       = var.asg_desired
}

# Monitoring Module
module "monitoring" {
  source = "./modules/monitoring"

  ecs_cluster_name = module.ecs_cluster.cluster_name
  alb_arn_suffix   = module.alb.alb_arn_suffix
  service_names    = ["frontend", "rails"]
  tags             = local.common_tags
}

# ECS Services Module
module "ecs_services" {
  source = "./modules/ecs_services"

  ecs_cluster_id    = module.ecs_cluster.cluster_id
  service_namespace = var.service_namespace
  service_namespace_name = module.ecs_cluster.service_namespace_name
  
  frontend_sg_id  = module.vpc.frontend_sg_id
  rails_sg_id     = module.vpc.rails_sg_id
  private_subnets = module.vpc.private_subnet_ids

  frontend_tg_arn = module.alb.frontend_tg_arn

  frontend_image = var.frontend_image
  rails_image    = var.rails_image

  frontend_cpu    = var.frontend_cpu
  frontend_memory = var.frontend_memory
  rails_cpu       = var.rails_cpu
  rails_memory    = var.rails_memory

  frontend_desired_count = var.frontend_desired_count
  rails_desired_count    = var.rails_desired_count

  ecs_task_exec_role_arn = module.iam.ecs_task_exec_role_arn
  cloudwatch_log_groups  = module.monitoring.cloudwatch_log_groups

  tags = local.common_tags
}