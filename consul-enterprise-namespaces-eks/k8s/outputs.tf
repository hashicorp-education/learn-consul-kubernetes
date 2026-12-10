# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

output "vpc_id" {
  value = aws_vpc.main_vpc.id
}
output "route_table_id" {
  value = aws_route_table.private.id
}
output "main_route_table_id" {
  value = aws_route_table.main.id
}
output "security_group_id" {
  value = aws_eks_cluster.eks-cluster.vpc_config.0.cluster_security_group_id
}

output "public-subnet-id" {
  value = aws_subnet.public.id
}

output "private-subnet-id" {
  value = aws_subnet.private.id
}

output "eks_security_group" {
  value = data.aws_security_group.eks_cluster.id
}