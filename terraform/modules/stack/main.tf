module "vpc" {
  source = "../vpc"

  vpc_name           = local.vpc_name
  cidr_block         = var.vpc_cidr
  subnet_cidrs       = local.subnet_cidrs
  availability_zones = local.availability_zones
  cluster_name       = local.cluster_name
}

module "eks" {
  source = "../eks"

  cluster_name    = local.cluster_name
  node_group_name = local.node_group_name

  instance_types = var.instance_types
  min_size       = var.min_size
  desired_size   = var.desired_size
  max_size       = var.max_size
  capacity_type  = var.capacity_type
  disk_size      = var.disk_size

  subnet_ids = module.vpc.subnet_ids
  depends_on = [module.vpc]
}

module "ecr" {
  source = "../ecr"

  repositories = local.repositories
  force_delete = var.environment != "prod"
}

data "aws_eks_cluster_auth" "eks" {
  name = module.eks.cluster_name
}

provider "kubernetes" {
  alias                  = "eks"
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
  token                  = data.aws_eks_cluster_auth.eks.token
}

provider "helm" {
  alias = "eks"

  kubernetes = {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
    token                  = data.aws_eks_cluster_auth.eks.token
  }
}

module "argocd" {
  source = "../argocd"

  providers = {
    kubernetes = kubernetes.eks
    helm       = helm.eks
  }

  environment = var.environment

  depends_on = [module.eks]
}

