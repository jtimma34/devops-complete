module "eks" {
  source                                   = "terraform-aws-modules/eks/aws"
  version                                  = "~> 21.0"
  name                                     = var.cluster_name
  kubernetes_version                       = var.cluster_version
  endpoint_private_access                  = var.cluster_endpoint_private_access
  endpoint_public_access                   = var.cluster_endpoint_public_access
  vpc_id                                   = module.vpc.vpc_id
  subnet_ids                               = module.vpc.public_subnets
  control_plane_subnet_ids                 = module.vpc.public_subnets
  addons                                   = var.cluster_addons
  eks_managed_node_groups                  = var.eks_managed_node_groups
  tags                                     = var.tags
  enable_cluster_creator_admin_permissions = true
}
