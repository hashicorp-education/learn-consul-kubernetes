data "aws_security_group" "eks_default" {
  id = aws_eks_cluster.eks-cluster.vpc_config.0.cluster_security_group_id
}


resource "aws_security_group_rule" "specific-cidrs-ingress" {
  from_port         = 0
  protocol          = "-1"
  security_group_id = data.aws_security_group.eks_default.id
  to_port           = 0
  type              = "ingress"
  # This is a list
  cidr_blocks = [var.eks_vpc_cidr_block.public, var.eks_vpc_cidr_block.private]
}
resource "aws_security_group_rule" "specific-cidrs-egress" {
  from_port         = 0
  protocol          = "-1"
  security_group_id = data.aws_security_group.eks_default.id
  to_port           = 0
  type              = "egress"
  # This is a list
  cidr_blocks = [var.eks_vpc_cidr_block.public, var.eks_vpc_cidr_block.private]
}