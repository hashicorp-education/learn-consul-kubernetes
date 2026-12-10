
resource "aws_iam_role" "eks_consul_namespaces" {
  assume_role_policy = <<-EOT
  {
    "Version": "2012-10-17",
    "Statement": [
      {
        "Action": "sts:AssumeRole",
        "Principal": {
          "Service": "eks.amazonaws.com"
        },
        "Effect": "Allow"
      },
      {
        "Action": "sts:AssumeRole",
        "Principal": {
          "Service": "ec2.amazonaws.com"
        },
        "Effect": "Allow"
      }
    ]
  }
  EOT
  #managed_policy_arns = [
  #  aws_iam_policy.eks_consul_namespaces.arn,
  #  var.eks_cluster_policy_arn,
  #]
}

resource "aws_iam_role_policy_attachment" "eks_cluster_policy_attachment" {
  role   = aws_iam_role.eks_consul_namespaces.name
  policy_arn = aws_iam_policy.eks_consul_namespaces.arn
  depends_on = [aws_iam_role.eks_consul_namespaces, aws_iam_policy.eks_consul_namespaces]
}

resource "aws_iam_role_policy_attachment" "eks_cluster_policy_attachment2" {
  role   = aws_iam_role.eks_consul_namespaces.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  depends_on = [aws_iam_role.eks_consul_namespaces]
}
