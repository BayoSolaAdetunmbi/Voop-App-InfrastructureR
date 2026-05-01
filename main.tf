#Provider.tf
provider "aws" {
  region = "us-east-1"
}

#-------------------------
# Main.tf
#---------------------------------
module "network" {
  source = "./modules/network"
}

module "ecr" {
  source = "./modules/ecr"
}

module "ecs" {
  source = "./modules/ecs"

  container_image = "nginx"
#  container_image = module.ecr.repository_url
  subnets         = module.network.public_subnets
  security_groups = [module.network.ecs_security_group]
}

