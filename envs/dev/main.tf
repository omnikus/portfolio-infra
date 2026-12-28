module "network" {
    source     = "../../modules/network"
    name       = var.name
    vpc_cidr   = var.vpc_cidr
    azs        = var.azs
}

module "ecr" {
  source = "../../modules/ecr"
  name = "${var.name}-api"
}

module "github_oidc" {
  source = "../../modules/github-oidc"
  name = var.name
  github_repository = var.github_repository
  ecr_repository_arn = module.ecr.repository_arn
}

module "eks" {
  count = var.enable_eks ? 1 : 0
  source = "../../modules/eks"

  name = var.name
  private_subnet_ids = module.network.private_subnet_ids
}