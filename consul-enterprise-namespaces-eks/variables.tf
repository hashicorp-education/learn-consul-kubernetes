# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

variable "eks_cluster_name" {
  description = "Name of the EKS Cluster that runs the Consul Enterprise cluster"
  type        = string
  default     = "eks-consul"
}
variable "license_name" {
  type        = string
  description = "The name of the Consul Enterprise license file. Place this file in the `./consul_enterprise/` directory"
  default     = "consul.hclic"

  validation {
    condition     = fileexists(pathexpand("./consul_enterprise/${var.license_name}"))
    error_message = "Consul Enterprise license file not found at ${var.license_name}. Please place the license file in the `./consul_enterprise/` directory."
  }
}

variable "default_tags" {
  type = map(string)
  default = {
    github = "hashicorp/learn-consul-kubernetes"
  }
}

variable "eks_cluster_ips_consul_server" {
  description = "The CIDR groups for the EKS Cluster's IP addresses"
  default = {
    vpc      = "10.100.0.0/16"
    private  = "10.100.1.0/24"
    public   = "10.100.2.0/24"
    internet = "0.0.0.0/0"
  }
}

variable "aws_region" {
  #default = "us-east-1"
  default = "eu-north-1"
  type    = string
}

variable "availability_zones" {
  description = "The AZs in which the Clusters will deploy"
  default = {
    zone_one = "eu-north-1a"
    zone_two = "eu-north-1b"
  }
}
