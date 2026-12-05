terraform {
  required_version = ">= 1.10"

  backend "s3" {}
}

module "stack" {
  source      = "../../modules/stack"
  environment = "staging"

  region         = var.region
  vpc_cidr       = var.vpc_cidr
  instance_types = var.instance_types
  capacity_type  = var.capacity_type
  min_size       = var.min_size
  desired_size   = var.desired_size
  max_size       = var.max_size
  disk_size      = var.disk_size
}
