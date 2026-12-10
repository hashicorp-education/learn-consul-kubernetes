
# The overall policy that the following resources are being attached to.
resource "aws_iam_policy" "eks_consul_namespaces" {
  policy = <<-EOT
  {
    "Version": "2012-10-17",
    "Statement": [
      {
        "Action": "*",
        "Effect": "Allow",
        "Resource": "*"
      }
    ]
  }
  EOT
}

resource "aws_iam_policy_attachment" "EKSWorkerNodePolicy" {
  name       = "eks-worker-node-policy"
  roles = [
    aws_iam_role.eks_consul_namespaces.name
  ]
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}

resource "aws_iam_policy_attachment" "EKSCNIPolicy" {
  name = "eks-cni-policy"
  roles = [
    aws_iam_role.eks_consul_namespaces.name
  ]
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

resource "aws_iam_policy_attachment" "EC2ContainerRegistryReadOnly" {
  name       = "ec2-container-registry-read-only"
  roles = [
    aws_iam_role.eks_consul_namespaces.name
  ]
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

resource "aws_iam_policy_attachment" "EKSClusterPolicy" {
  name       = "eks-cluster-policy"
  roles = [
    aws_iam_role.eks_consul_namespaces.name
  ]
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}