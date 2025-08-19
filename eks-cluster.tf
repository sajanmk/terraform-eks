module "eks" {
  source             = "terraform-aws-modules/eks/aws"
  version            = "21.1.0"
  name               = local.cluster_name
  kubernetes_version = var.kubernetes_version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  enable_irsa = true

  tags = {
    cluster = "demo"
  }

  eks_managed_node_groups = {
    node_group = {
      ami_type       = "AL2_x86_64"
      instance_types = ["t3.medium"]

      min_size     = 1
      max_size     = 3
      desired_size = 1

      vpc_security_group_ids = [aws_security_group.worker_node_sg.id]
    }
  }
}
