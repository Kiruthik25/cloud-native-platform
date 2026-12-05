locals {
  vpc_name        = "EKS-Demo-VPC-${var.environment}"
  cluster_name    = "eks-cluster-${var.environment}"
  node_group_name = "eks-node-group-${var.environment}"

  availability_zones = [for suffix in var.availability_zone_suffixes : "${var.region}${suffix}"]
  subnet_cidrs = [
    for index, zone in local.availability_zones : cidrsubnet(var.vpc_cidr, 8, index + 1)
  ]

  repositories = [for repository in [
    "frontend",
    "gateway",
    "auth",
    "order-service",
    "orders",
    "product-service",
    "user-service",
  ] : "${var.environment}/${repository}"]
}
