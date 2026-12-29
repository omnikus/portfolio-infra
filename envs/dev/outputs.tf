output "vpc_id" {
  value = module.network.vpc_id
}

output "ecr_repository_url" {
  value = module.ecr.repository_url
}

output "github_actions_role_arn" {
  description = "Role that Github Actions assumes through oidc"
  value       = module.github_oidc.role_arn
}

output "eks_cluster_name" {
  value = var.enable_eks ? module.eks[0].cluster_name : null
}