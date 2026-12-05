
moved {
  from = module.vpc
  to   = module.stack.module.vpc
}

moved {
  from = module.eks
  to   = module.stack.module.eks
}

moved {
  from = module.ecr
  to   = module.stack.module.ecr
}

moved {
  from = module.argocd
  to   = module.stack.module.argocd
}

moved {
  from = data.aws_eks_cluster_auth.eks
  to   = module.stack.data.aws_eks_cluster_auth.eks
}
