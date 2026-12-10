# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

data "aws_region" "current" {}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      # version = "3.66.0"
      version = "6.73.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = var.default_tags
  }
}

module "kubernetes" {
  source                       = "./k8s"
  eks_cluster_name             = var.eks_cluster_name
  eks_vpc_cidr_block           = var.eks_cluster_ips_consul_server
  availability_zones           = var.availability_zones
}

module "prepare_for_consul_enterprise" {
  source              = "./consul_enterprise"
  eks_cluster_name    = var.eks_cluster_name
  license_name        = var.license_name
  cluster_subnet_id   = module.kubernetes.public-subnet-id
  vpc_id              = module.kubernetes.vpc_id
  depends_on          = [module.kubernetes]
  region              = var.aws_region
}
